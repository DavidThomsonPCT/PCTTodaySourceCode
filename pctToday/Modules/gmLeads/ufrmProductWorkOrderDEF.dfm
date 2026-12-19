object frmProductWorkOrderDEF: TfrmProductWorkOrderDEF
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Product Work Order Data Entry'
  ClientHeight = 912
  ClientWidth = 1090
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
    Width = 1090
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 98
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmProductLines.imgLstNavButtons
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
    object pnlProductLine: TPanel
      Left = 904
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
    object btnViewRework: TButton
      Left = 112
      Top = 8
      Width = 209
      Height = 25
      Caption = 'View/Add Process Improvement'
      TabOrder = 2
      OnClick = btnViewReworkClick
    end
    object btnCost: TButton
      Left = 519
      Top = 8
      Width = 145
      Height = 25
      Caption = 'Costing'
      TabOrder = 3
      OnClick = btnCostClick
    end
    object btnPO: TButton
      Left = 327
      Top = 10
      Width = 186
      Height = 25
      Caption = 'View/Add Purchase Orders'
      TabOrder = 4
      OnClick = btnPOClick
    end
    object Button1: TButton
      Left = 670
      Top = 8
      Width = 102
      Height = 25
      Caption = 'Print Workorder'
      TabOrder = 5
      OnClick = Button1Click
    end
    object btnJobFolderLink: TButton
      Left = 778
      Top = 8
      Width = 120
      Height = 25
      Caption = 'Job Folder Link'
      TabOrder = 6
      WordWrap = True
      OnClick = btnJobFolderLinkClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1090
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
    TabOrder = 1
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
      Left = 340
      Top = 75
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
      Left = 364
      Top = 27
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Stage'
    end
    object Label19: TLabel
      Left = 355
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
      Left = 667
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
      Left = 348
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
    object Label36: TLabel
      Left = 40
      Top = 123
      Width = 39
      Height = 13
      Alignment = taRightJustify
      Caption = 'Address'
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
      Left = 398
      Top = 72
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
      Left = 398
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
      Left = 398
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
      Left = 398
      Top = 24
      DataBinding.DataField = 'Stage'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 250
    end
    object edtStageAmount: TcxDBCurrencyEdit
      Left = 398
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
      Left = 667
      Top = 48
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsProductInfo
      Properties.ReadOnly = True
      Properties.ScrollBars = ssVertical
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Height = 93
      Width = 388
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
      Left = 398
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
    object edtAddress: TcxDBTextEdit
      Left = 84
      Top = 120
      DataBinding.DataField = 'Address'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 250
    end
  end
  object pnlLeft: TPanel
    Left = 0
    Top = 216
    Width = 729
    Height = 696
    Align = alLeft
    TabOrder = 2
    object pnlJobContacts: TJvCaptionPanel
      Left = 1
      Top = 168
      Width = 727
      Height = 192
      Align = alTop
      Buttons = []
      Caption = 'Job Contacts'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object grdJobContacts: TcxGrid
        Left = 1
        Top = 24
        Width = 719
        Height = 161
        Align = alClient
        TabOrder = 0
        object tvJobContacts: TcxGridDBTableView
          PopupMenu = pmClearContacts
          OnDblClick = tvJobContactsDblClick
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvJobContactsEditing
          DataController.DataSource = dsJobContacts
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          Styles.ContentOdd = dmApplianceTracking.styOddRow
          object tvJobContactsJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 62
          end
          object tvJobContactsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvJobContactsRoleType: TcxGridDBColumn
            Caption = 'Role'
            DataBinding.FieldName = 'RoleType'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 128
          end
          object tvJobContactsFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 108
          end
          object tvJobContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvJobContactsTitle: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object tvJobContactsPhone: TcxGridDBColumn
            Caption = 'Office'
            DataBinding.FieldName = 'Phone'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 93
          end
          object tvJobContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object tvJobContactsEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.SingleClick = True
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 171
          end
          object tvJobContactsName: TcxGridDBColumn
            DataBinding.FieldName = 'Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 119
          end
          object tvJobContactsSort: TcxGridDBColumn
            DataBinding.FieldName = 'Sort'
            DataBinding.IsNullValueType = True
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
    object pnlPO: TJvCaptionPanel
      Left = 1
      Top = 360
      Width = 727
      Height = 137
      Align = alTop
      Buttons = []
      Caption = 'Purchase Orders'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdPOs: TcxGrid
        Left = 1
        Top = 24
        Width = 719
        Height = 106
        Align = alClient
        TabOrder = 0
        object tvPOs: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsWOPOs
          DataController.DetailKeyFieldNames = 'PO_Num'
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvPOsPONumMain
            end
            item
              Format = '$,0;($,0)'
              Kind = skSum
              Column = tvPOsAmount
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          object tvPOsPO_Num: TcxGridDBColumn
            Caption = 'PO ID'
            DataBinding.FieldName = 'PO_Num'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPOsPONumMain: TcxGridDBColumn
            Caption = 'PO#'
            DataBinding.FieldName = 'PONumMain'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvPOsSplitNumber: TcxGridDBColumn
            Caption = 'Part'
            DataBinding.FieldName = 'SplitNumber'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object tvPOsSplitCount: TcxGridDBColumn
            Caption = 'PO Part'
            DataBinding.FieldName = 'SplitCount'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvPOsPOType: TcxGridDBColumn
            Caption = 'PO Type'
            DataBinding.FieldName = 'POType'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 105
          end
          object tvPOsVendor: TcxGridDBColumn
            DataBinding.FieldName = 'Vendor'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 260
          end
          object tvPOsAmount: TcxGridDBColumn
            Caption = 'PO Amount'
            DataBinding.FieldName = 'Amount'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 105
          end
          object tvPOsEstimatedArrivalDate: TcxGridDBColumn
            Caption = 'Estimated Arrival Date'
            DataBinding.FieldName = 'EstimatedArrivalDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object tvPOsDescription: TcxGridDBColumn
            DataBinding.FieldName = 'Description'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 476
          end
        end
        object lvPOs: TcxGridLevel
          GridView = tvPOs
        end
      end
    end
    object pnlFollowUp: TJvCaptionPanel
      Left = 1
      Top = 497
      Width = 727
      Height = 198
      Align = alClient
      Buttons = []
      BorderStyle = bsNone
      Caption = 'Follow-Up'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object grdFollowUps: TcxGrid
        Left = 1
        Top = 24
        Width = 725
        Height = 173
        Align = alClient
        TabOrder = 0
        LookAndFeel.ScrollbarMode = sbmClassic
        object tvFollowUps: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCanFocusRecord = tvFollowUpsCanFocusRecord
          OnEditKeyDown = tvFollowUpsEditKeyDown
          DataController.DataSource = dsFollowUps
          DataController.DetailKeyFieldNames = 'ID'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Inserting = False
          OptionsSelection.InvertSelect = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmApplianceTracking.styOddRow
          OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
          OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
          object tvFollowUpsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object tvFollowUpsWONum: TcxGridDBColumn
            Caption = 'WO#'
            DataBinding.FieldName = 'WONum'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvFollowUpsLoggedDate: TcxGridDBColumn
            Caption = 'Log In Date'
            DataBinding.FieldName = 'LoggedDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            SortIndex = 0
            SortOrder = soDescending
            Width = 85
          end
          object tvFollowUpsLoggedBy: TcxGridDBColumn
            Caption = 'Logged In By'
            DataBinding.FieldName = 'LoggedBy'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 76
          end
          object tvFollowUpsContact: TcxGridDBColumn
            DataBinding.FieldName = 'Contact'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 78
          end
          object tvFollowUpsFollowUpNotes: TcxGridDBColumn
            Caption = 'Follow-Up Comments'
            DataBinding.FieldName = 'Comments'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxMemoProperties'
            HeaderAlignmentHorz = taCenter
            Width = 224
          end
          object tvFollowUpsActionTakenID: TcxGridDBColumn
            Caption = 'Contact Method'
            DataBinding.FieldName = 'ActionTakenID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'MethodOfContact'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsMethodOfContactJobs
            HeaderAlignmentHorz = taCenter
            Width = 141
          end
          object tvFollowUpsNextFollowUp: TcxGridDBColumn
            Caption = 'Next Follow-Up'
            DataBinding.FieldName = 'FollowUpDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.ShowTime = False
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
        end
        object lvFollowUps: TcxGridLevel
          GridView = tvFollowUps
        end
      end
    end
    object pnlWOInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 727
      Height = 167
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
        Top = 26
        Width = 29
        Height = 13
        Caption = 'WO #'
      end
      object Label4: TLabel
        Left = 134
        Top = 26
        Width = 24
        Height = 13
        Caption = 'Type'
      end
      object Label9: TLabel
        Left = 11
        Top = 50
        Width = 59
        Height = 26
        Alignment = taRightJustify
        Caption = 'Work Order Description'
        WordWrap = True
      end
      object lbCancelBy: TLabel
        Left = 566
        Top = 25
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object edtID: TcxDBTextEdit
        Left = 76
        Top = 23
        DataBinding.DataField = 'ID'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 45
      end
      object edtType: TcxDBLookupComboBox
        Left = 164
        Top = 23
        DataBinding.DataField = 'TypeID'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsType
        Properties.OnCloseUp = edtTypePropertiesCloseUp
        Properties.OnNewLookupDisplayText = edtTypePropertiesNewLookupDisplayText
        TabOrder = 1
        OnExit = edtTypePropertiesCloseUp
        Width = 125
      end
      object edtDescription: TcxDBMemo
        Left = 76
        Top = 50
        DataBinding.DataField = 'Description'
        DataBinding.DataSource = dsWorkOrder
        Properties.ScrollBars = ssVertical
        TabOrder = 2
        Height = 106
        Width = 593
      end
      object edtCancelledBy: TcxDBTextEdit
        Left = 584
        Top = 22
        DataBinding.DataField = 'CancelledBy'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 85
      end
      object edtCancelledDate: TcxDBDateEdit
        Left = 441
        Top = 22
        DataBinding.DataField = 'CancelledDate'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtCancelledDatePropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        OnExit = edtCancelledDatePropertiesCloseUp
        Width = 95
      end
      object btnCancelWO: TButton
        Left = 360
        Top = 21
        Width = 75
        Height = 23
        Caption = 'Cancel WO'
        TabOrder = 5
        OnClick = btnCancelWOClick
      end
    end
  end
  object ScrollBox1: TScrollBox
    Left = 729
    Top = 216
    Width = 361
    Height = 696
    VertScrollBar.Position = 22
    Align = alClient
    TabOrder = 3
    object pnlLogin: TJvCaptionPanel
      Left = 0
      Top = -22
      Width = 340
      Height = 60
      Align = alTop
      Buttons = []
      Caption = 'Work Order Login'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label2: TLabel
        Left = 35
        Top = 28
        Width = 25
        Height = 13
        Alignment = taRightJustify
        Caption = 'Login'
      end
      object Label1: TLabel
        Left = 193
        Top = 28
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object edtLoginDate: TcxDBDateEdit
        Left = 66
        Top = 25
        DataBinding.DataField = 'LoginDate'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 95
      end
      object edtLoginBy: TcxDBTextEdit
        Left = 211
        Top = 25
        DataBinding.DataField = 'LoginBy'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 85
      end
    end
    object pnlProcessed: TJvCaptionPanel
      Left = 0
      Top = 38
      Width = 340
      Height = 355
      Align = alTop
      Buttons = []
      Caption = 'Processed'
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
        334
        349)
      object Label26: TLabel
        Left = 27
        Top = 328
        Width = 49
        Height = 13
        Alignment = taRightJustify
        Anchors = [akLeft, akBottom]
        Caption = 'Processed'
      end
      object Label13: TLabel
        Left = 198
        Top = 328
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Anchors = [akLeft, akBottom]
        Caption = 'By'
      end
      object edtProcessedDate: TcxDBDateEdit
        Left = 82
        Top = 325
        Anchors = [akLeft, akBottom]
        DataBinding.DataField = 'ProcessedDate'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtProcessedDatePropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        OnExit = edtProcessedDatePropertiesCloseUp
        Width = 95
      end
      object edtProcessedBy: TcxDBTextEdit
        Left = 216
        Top = 325
        Anchors = [akLeft, akBottom]
        DataBinding.DataField = 'ProcessedBy'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 85
      end
      object gbProcessInfo: TGroupBox
        Left = 7
        Top = 23
        Width = 320
        Height = 71
        Caption = 'Process Information'
        TabOrder = 1
        object Label34: TLabel
          Left = 22
          Top = 18
          Width = 75
          Height = 13
          Alignment = taRightJustify
          Caption = 'Costs Complete'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label31: TLabel
          Left = 85
          Top = 45
          Width = 12
          Height = 13
          Alignment = taRightJustify
          Caption = 'By'
        end
        object edtCostsCompleteDate: TcxDBDateEdit
          Left = 103
          Top = 15
          DataBinding.DataField = 'CostsCompleteDate'
          DataBinding.DataSource = dsWorkOrder
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnCloseUp = edtCostsCompleteDatePropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          OnExit = edtCostsCompleteDatePropertiesCloseUp
          Width = 121
        end
        object edtCostsCompleteBy: TcxDBTextEdit
          Left = 103
          Top = 42
          DataBinding.DataField = 'CostsCompleteBy'
          DataBinding.DataSource = dsWorkOrder
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 122
        end
      end
      object gbProcessInfoMC: TGroupBox
        Left = 7
        Top = 27
        Width = 320
        Height = 290
        Caption = 'Process Information'
        TabOrder = 0
        object Label12: TLabel
          Left = 51
          Top = 19
          Width = 102
          Height = 13
          Alignment = taRightJustify
          Caption = 'Misc. Charge Amount'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label14: TLabel
          Left = 66
          Top = 47
          Width = 87
          Height = 13
          Alignment = taRightJustify
          Caption = 'Misc. Charge Sent'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label25: TLabel
          Left = 57
          Top = 74
          Width = 96
          Height = 13
          Alignment = taRightJustify
          Caption = 'Builder PO Received'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label30: TLabel
          Left = 42
          Top = 101
          Width = 111
          Height = 13
          Alignment = taRightJustify
          Caption = 'Builder PO Received By'
        end
        object Label44: TLabel
          Left = 7
          Top = 156
          Width = 73
          Height = 13
          Alignment = taRightJustify
          Caption = 'Payment Notes'
        end
        object Label45: TLabel
          Left = 13
          Top = 130
          Width = 49
          Height = 13
          Alignment = taRightJustify
          Caption = 'Builder PO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object edtTotalMiscCharge: TcxDBCurrencyEdit
          Left = 159
          Top = 16
          DataBinding.DataField = 'TotalMiscCharge'
          DataBinding.DataSource = dsGetMiscChargeAmount
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 121
        end
        object edtMiscChargeSent: TcxDBDateEdit
          Left = 159
          Top = 44
          DataBinding.DataField = 'MiscChargeSent'
          DataBinding.DataSource = dsWorkOrder
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 121
        end
        object edtBuilderPOReceiveDate: TcxDBDateEdit
          Left = 159
          Top = 71
          DataBinding.DataField = 'BuilderPOReceivedDate'
          DataBinding.DataSource = dsWorkOrder
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnCloseUp = edtBuilderPOReceiveDatePropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          OnExit = edtBuilderPOReceiveDatePropertiesCloseUp
          Width = 121
        end
        object edtBuilderPOReceiveBy: TcxDBTextEdit
          Left = 159
          Top = 98
          DataBinding.DataField = 'BuilderPOReceivedBy'
          DataBinding.DataSource = dsWorkOrder
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 121
        end
        object mPaymentNotes: TcxDBMemo
          Left = 3
          Top = 172
          DataBinding.DataField = 'PaymentNotes'
          DataBinding.DataSource = dsWorkOrder
          Properties.ScrollBars = ssVertical
          TabOrder = 4
          Height = 113
          Width = 314
        end
        object edtBuilderPOLink: TcxDBHyperLinkEdit
          Left = 68
          Top = 125
          DataBinding.DataField = 'BuilderPOLink'
          DataBinding.DataSource = dsWorkOrder
          PopupMenu = pmBuildPO
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.UsePrefix = upNever
          TabOrder = 5
          Width = 212
        end
      end
    end
    object pnlReceived: TJvCaptionPanel
      Left = 0
      Top = 393
      Width = 340
      Height = 60
      Align = alTop
      Buttons = []
      Caption = 'Material Received'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object Label27: TLabel
        Left = 32
        Top = 28
        Width = 44
        Height = 13
        Alignment = taRightJustify
        Caption = 'Received'
      end
      object Label20: TLabel
        Left = 224
        Top = 28
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object edtReadyToScheduleDate: TcxDBDateEdit
        Left = 82
        Top = 25
        DataBinding.DataField = 'ReadyToScheduleDate'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtReadyToScheduleDatePropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnExit = edtReadyToScheduleDatePropertiesCloseUp
        Width = 95
      end
      object edtReadyToScheduleBy: TcxDBTextEdit
        Left = 242
        Top = 25
        DataBinding.DataField = 'ReadyToScheduleBy'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 85
      end
    end
    object pnlInstallStart: TJvCaptionPanel
      Left = 0
      Top = 453
      Width = 340
      Height = 143
      Align = alTop
      Buttons = []
      Caption = 'Install Start'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      object Label28: TLabel
        Left = 20
        Top = 109
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = 'Install Start'
      end
      object Label23: TLabel
        Left = 224
        Top = 109
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object Label37: TLabel
        Left = 26
        Top = 28
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Technician'
      end
      object Label38: TLabel
        Left = 203
        Top = 29
        Width = 33
        Height = 13
        Alignment = taRightJustify
        Caption = 'Stop #'
      end
      object Label39: TLabel
        Left = 23
        Top = 55
        Width = 53
        Height = 13
        Alignment = taRightJustify
        Caption = 'Appt. Date'
      end
      object Label40: TLabel
        Left = 214
        Top = 55
        Width = 22
        Height = 13
        Alignment = taRightJustify
        Caption = 'Time'
      end
      object Label41: TLabel
        Left = 1
        Top = 82
        Width = 75
        Height = 13
        Alignment = taRightJustify
        Caption = 'Scheduled Date'
      end
      object Label42: TLabel
        Left = 224
        Top = 82
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object edtStartDate: TcxDBDateEdit
        Left = 82
        Top = 106
        DataBinding.DataField = 'StartDate'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtStartDatePropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        OnExit = edtStartDatePropertiesCloseUp
        Width = 95
      end
      object edtStartBy: TcxDBTextEdit
        Left = 242
        Top = 106
        DataBinding.DataField = 'StartBy'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 85
      end
      object edtTechnician: TcxDBTextEdit
        Left = 82
        Top = 25
        DataBinding.DataField = 'Technician'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Properties.OnChange = edtTechnicianPropertiesChange
        TabOrder = 0
        Width = 95
      end
      object edtStopNumber: TcxDBCurrencyEdit
        Left = 242
        Top = 25
        DataBinding.DataField = 'StopNumber'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Properties.OnChange = edtTechnicianPropertiesChange
        TabOrder = 1
        Width = 47
      end
      object edtAppointmentDate: TcxDBDateEdit
        Left = 82
        Top = 52
        DataBinding.DataField = 'AppointmentDate'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Properties.OnChange = edtTechnicianPropertiesChange
        Properties.OnEditValueChanged = edtAppointmentDatePropertiesEditValueChanged
        TabOrder = 2
        Width = 95
      end
      object edtAppointmentTime: TcxDBTimeEdit
        Left = 242
        Top = 52
        DataBinding.DataField = 'AppointmentDate'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Properties.OnChange = edtTechnicianPropertiesChange
        TabOrder = 3
        Width = 85
      end
      object edtScheduledBy: TcxDBTextEdit
        Left = 242
        Top = 79
        DataBinding.DataField = 'ScheduledBy'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 85
      end
      object edtScheduledDate: TcxDBDateEdit
        Left = 82
        Top = 79
        DataBinding.DataField = 'ScheduledDate'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 95
      end
    end
    object pnlComplete: TJvCaptionPanel
      Left = 0
      Top = 596
      Width = 340
      Height = 96
      Align = alTop
      Buttons = []
      Caption = 'Complete'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 4
      object Label29: TLabel
        Left = 12
        Top = 28
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'Completed'
      end
      object Label24: TLabel
        Left = 224
        Top = 28
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object Label43: TLabel
        Left = 32
        Top = 55
        Width = 30
        Height = 13
        Alignment = taRightJustify
        Caption = 'Image'
      end
      object edtCompleteDate: TcxDBDateEdit
        Left = 69
        Top = 25
        DataBinding.DataField = 'CompleteDate'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtStartDatePropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnExit = edtCompleteDatePropertiesCloseUp
        Width = 95
      end
      object edtCompleteBy: TcxDBTextEdit
        Left = 242
        Top = 25
        DataBinding.DataField = 'CompleteBy'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 85
      end
      object edtImagePath: TcxDBHyperLinkEdit
        Left = 67
        Top = 52
        DataBinding.DataField = 'ImagePath'
        DataBinding.DataSource = dsWorkOrder
        PopupMenu = pmImage
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.UsePrefix = upNever
        TabOrder = 2
        Width = 260
      end
    end
  end
  object alDB: TActionList
    Images = dmProductLines.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 856
    Top = 88
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 10
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 9
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datWorkOrder: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    AfterOpen = datWorkOrderAfterOpen
    AfterPost = datWorkOrderAfterPost
    OnNewRecord = datWorkOrderNewRecord
    CommandText = 'SELECT * '#13#10'FROM ProductWorkOrders'#13#10'WHERE ID = :WONum'#13#10
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 136
    Top = 288
  end
  object dsWorkOrder: TDataSource
    DataSet = datWorkOrder
    Left = 168
    Top = 288
  end
  object qryType: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProductWOType'#13#10'ORDER BY ID'
    Parameters = <>
    Left = 104
    Top = 449
  end
  object dsType: TDataSource
    DataSet = qryType
    Left = 104
    Top = 497
  end
  object qryJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.Par' +
      't) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum A' +
      'S VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',J' +
      'D.Job_Location'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Committed_Delivery_' +
      'Date'#13#10#9',JD.Shipped'#13#10#9',JD.JobFolderLink'#13#10#9',JD.Sales_Initial'#13#10#9',JD' +
      '.Owner'#13#10#9',JD.Buyer'#13#10#9',JD.pd_Plan'#13#10#9',JD.Elevation'#13#10#9',JD.Layout'#13#10#9 +
      ',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',CTL.SuitePOBox'#13#10#9',CTL.Stat' +
      'e'#13#10#9',CTL.Zip'#13#10#9',ISNULL(CTL.Street_Num,'#39#39')+'#13#10#9' ISNULL('#39', '#39'+CTL.St' +
      'reet_Name,'#39#39')+'#13#10#9' ISNULL('#39', '#39'+CTL.SuitePOBox,'#39#39')+'#13#10#9' ISNULL('#39', '#39 +
      '+CTL.State,'#39#39')+'#13#10#9' ISNULL('#39', '#39'+CTL.Zip,'#39#39') AS Address'#13#10'FROM PCJo' +
      'bData JD'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorI' +
      'D'#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10'WHERE JD' +
      '.ID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3998610000c
      end>
    Left = 424
    Top = 120
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 464
    Top = 120
  end
  object qryAssignedTo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProductWOAssignedTo'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 40
    Top = 449
  end
  object dsAssignedTo: TDataSource
    DataSet = qryAssignedTo
    Left = 40
    Top = 497
  end
  object dsFollowUps: TDataSource
    DataSet = datFollowUps
    Left = 176
    Top = 799
  end
  object qryActionTaken: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM FollowupActions'#13#10'ORDER BY ActionTaken'#13#10
    Parameters = <>
    Left = 176
    Top = 631
  end
  object dsActionTaken: TDataSource
    DataSet = qryActionTaken
    Left = 176
    Top = 663
  end
  object qryJobContacts: TADODataSet
    Connection = dmProductLines.conMPCS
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
    Left = 568
    Top = 452
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 600
    Top = 452
  end
  object updJobRole: TADOCommand
    Connection = dmProductLines.conMPCS
    Parameters = <>
    Left = 424
    Top = 439
  end
  object pmClearContacts: TPopupMenu
    Left = 952
    Top = 129
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object qryProductInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryProductInfoAfterOpen
    CommandText = 
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'#13#10'DECLARE @JOBID INT ' +
      '= :JobID'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10'DECLARE @WHERE VARCHAR(50)'#13 +
      #10'DECLARE @PRODUCT VARCHAR(50)'#13#10#13#10'SET @PRODUCT = '#13#10#9'CASE '#13#10#9#9'WHEN' +
      ' @PRODUCTLINEID = 1 THEN '#39'PCJobData'#39#13#10#9#9'WHEN @PRODUCTLINEID = 2 ' +
      'THEN '#39'Appliance'#39#13#10#9#9'WHEN @PRODUCTLINEID = 3 THEN '#39'CounterTop'#39#13#10#9 +
      #9'WHEN @PRODUCTLINEID = 4 THEN '#39'Floor'#39#13#10#9#9'WHEN @PRODUCTLINEID = 5' +
      ' THEN '#39'Tile'#39#13#10#9#9'WHEN @PRODUCTLINEID = 6 THEN '#39'Wood'#39#13#10#9#9'WHEN @PRO' +
      'DUCTLINEID = 7 THEN '#39'Carpet'#39#13#10#9#9'WHEN @PRODUCTLINEID = 8 THEN '#39'Wi' +
      'ndow'#39#13#10#9#9'WHEN @PRODUCTLINEID = 9 THEN '#39'Design'#39#13#10#9'END'#13#10#13#10'IF @PROD' +
      'UCTLINEID <> 1'#13#10'BEGIN'#13#10#9'SET @SQL = '#13#10#9#9#39'SELECT P.ID AS ProductID' +
      ', P.Description, S.<Product>Stage AS Stage'#13#10#9#9#9',S.<Product>Stage' +
      'Amount AS StageAmount'#13#10#9#9#9',S.<Product>StageDate AS StageDate'#13#10#9#9 +
      ' FROM <Product>_Jobs P'#13#10#9#9#9'INNER JOIN v<Product>Stage S ON S.ID ' +
      '= P.ID'#13#10#9#9' WHERE P.JobID = '#39' + CAST(@JOBID AS VARCHAR(10))'#13#10#13#10#9'S' +
      'ET @SQL = REPLACE(@SQL,'#39'<Product>'#39', @PRODUCT)'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13 +
      #10#9'SET @SQL = '#13#10#9#9#39'SELECT P.ID AS ProductID, P.Description, S.Cab' +
      'inetJobStage AS Stage'#13#10#9#9#9',S.CabinetJobStageAmount AS StageAmoun' +
      't'#13#10#9#9#9',S.CabinetJobStageDate AS StageDate'#13#10#9#9' FROM PCJobData P'#13#10 +
      #9#9#9'INNER JOIN vCabinetStage S ON S.ID = P.ID'#13#10#9#9' WHERE P.ID = '#39' ' +
      '+ CAST(@JOBID AS VARCHAR(10))'#13#10'END'#13#10#13#10'EXEC (@SQL)'
    Parameters = <
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = 8
      end
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 401893
      end>
    Left = 752
    Top = 105
  end
  object dsProductInfo: TDataSource
    DataSet = qryProductInfo
    Left = 800
    Top = 105
  end
  object datFollowUps: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datFollowUpsBeforePost
    OnNewRecord = datFollowUpsNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM WorkOrder_FollowUp'#13#10'WHERE WONum = :WONum'#13#10'ORDER B' +
      'Y ID DESC'#13#10
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 95
    Top = 799
  end
  object qryMethodOfContactJobs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM MethodOfContactJobs'#13#10
    Parameters = <>
    Left = 448
    Top = 648
  end
  object dsMethodOfContactJobs: TDataSource
    DataSet = qryMethodOfContactJobs
    Left = 448
    Top = 681
  end
  object qryProductLines: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM ProductLine'
    Parameters = <>
    Left = 257
    Top = 651
  end
  object dsProductLines: TDataSource
    DataSet = qryProductLines
    Left = 257
    Top = 683
  end
  object qryReworkCount: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS ReworkCount'#13#10'FROM ProductReWorks'#13#10'WHERE JobID' +
      ' = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 224
    Top = 282
  end
  object dsWOPOs: TDataSource
    DataSet = qryWOPOs
    Left = 331
    Top = 287
  end
  object qryWOPOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'#13#10#13#10'INSERT INTO @T' +
      'ABLE'#13#10'SELECT PO_Num, MAX(SplitNumbEr) FROM _MTO_PurchaseOrders W' +
      'HERE SplitNumber > 1 GROUP BY PO_Num'#13#10#13#10#13#10'SELECT '#13#10#9'PO.PO_Num'#13#10#9 +
      ',ISNULL(PO.PoNumMain, PO.PO_Num) As PONumMain'#13#10#9',SplitNumber'#13#10#9',' +
      'CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.SplitNu' +
      'mber AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) END ' +
      'AS SplitCount'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 THEN '#39'Labour'#39 +
      ' ELSE '#39'Material'#39' END AS POType'#13#10#9',V.CompanyName AS Vendor'#13#10#9',PO.' +
      'Amount'#13#10#9',PO.Description'#13#10#9',PO.EstimatedArrivalDate'#13#10'FROM _MTO_P' +
      'urchaseOrders PO'#13#10#9'LEFT OUTER JOIN @TABLE T ON T.PONum = PO.PO_N' +
      'um'#13#10#9'LEFT OUTER JOIN Vendor V ON V.VendorID = PO.VendorID '#13#10'WHER' +
      'E PO.WOID = :WOID'#13#10
    Parameters = <
      item
        Name = 'WOID'
        DataType = ftInteger
        Size = -1
        Value = 6
      end>
    Left = 291
    Top = 287
  end
  object qryGetMiscChargeAmount: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT  '#13#10#9'CASE '#13#10#9#9'WHEN TypeID = 3 THEN ISNULL(OnSiteLaborCost,' +
      '0)+ISNULL(OnSiteMaterialCost,0)+ISNULL(AdminCost,0)+ISNULL(Deliv' +
      'eryCost,0)+ISNULL(OffSiteLaborCost,0)+ISNULL(OffSiteMaterial,0)+' +
      'ISNULL(Markup,0)+ISNULL(PO.POAmount,0) ELSE'#13#10#9#9#9' ISNULL(OnSiteLa' +
      'borCost,0)+ISNULL(OnSiteMaterialCost,0)+ISNULL(AdminCost,0)+ISNU' +
      'LL(DeliveryCost,0)+ISNULL(OffSiteLaborCost,0)+ISNULL(OffSiteMate' +
      'rial,0)+ISNULL(Markup,0) END AS TotalMiscCharge'#13#10'FROM ProductCos' +
      'ting PC'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.ID = PC.WOID'#13#10#9'L' +
      'EFT OUTER JOIN ('#13#10#9#9'SELECT WOID, JobID, ProductLineID, SUM(Amoun' +
      't) AS POAmount'#13#10#9#9'FROM _MTO_PurchaseOrders '#13#10#9#9'GROUP BY WOID, Jo' +
      'bID, ProductLineID) PO ON PO.JobID = WO.JobID AND PO.ProductLine' +
      'ID = WO.ProductLineID AND PO.WOID = WO.ID'#13#10'WHERE PC.WOID = :WOID'
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 200
    Top = 433
  end
  object dsGetMiscChargeAmount: TDataSource
    DataSet = qryGetMiscChargeAmount
    Left = 200
    Top = 481
  end
  object pmImage: TPopupMenu
    Left = 921
    Top = 721
    object AddImage1: TMenuItem
      Caption = 'Add Image'
      OnClick = AddImage1Click
    end
    object ClearImage1: TMenuItem
      Caption = 'Clear Image'
      OnClick = ClearImage1Click
    end
  end
  object OpenPictureDialog1: TOpenPictureDialog
    Left = 833
    Top = 800
  end
  object frxWorkOrderPrint: TfrxReport
    Version = '2023.3.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45159.577188807900000000
    ReportOptions.LastChange = 45169.387860451390000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 409
    Top = 313
    Datasets = <
      item
        DataSet = frxWorkOrder
        DataSetName = 'WorkOrder'
      end
      item
        DataSet = frxPurchaseOrders
        DataSetName = 'PurchaseOrders'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 7.559060000000000000
        Top = 347.716760000000000000
        Visible = False
        Width = 740.409927000000000000
        DataSet = frxWorkOrder
        DataSetName = 'WorkOrder'
        KeepHeader = True
        RowCount = 0
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 34.015770000000000000
        Top = 377.953000000000000000
        Width = 740.409927000000000000
        DataSet = frxPurchaseOrders
        DataSetName = 'PurchaseOrders'
        RowCount = 0
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Width = 733.228820000000000000
          Height = 34.015770000000000000
          Frame.Typ = []
        end
        object PurchaseOrdersPONumMain: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 5.779530000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DataField = 'PONumMain'
          DataSet = frxPurchaseOrders
          DataSetName = 'PurchaseOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[PurchaseOrders."PONumMain"]')
          ParentFont = False
        end
        object PurchaseOrdersSplitCount: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 72.488250000000000000
          Top = 5.779530000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataField = 'SplitCount'
          DataSet = frxPurchaseOrders
          DataSetName = 'PurchaseOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[PurchaseOrders."SplitCount"]')
          ParentFont = False
        end
        object PurchaseOrdersIssued_By: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 136.740260000000000000
          Top = 5.779530000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'Issued_By'
          DataSet = frxPurchaseOrders
          DataSetName = 'PurchaseOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[PurchaseOrders."Issued_By"]')
          ParentFont = False
        end
        object PurchaseOrdersVendor: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 231.228510000000000000
          Top = 5.779530000000000000
          Width = 170.078850000000000000
          Height = 18.897650000000000000
          DataField = 'Vendor'
          DataSet = frxPurchaseOrders
          DataSetName = 'PurchaseOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[PurchaseOrders."Vendor"]')
          ParentFont = False
        end
        object PurchaseOrdersDescription: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 406.071120000000000000
          Top = 1.779530000000000000
          Width = 325.039580000000000000
          Height = 30.236240000000000000
          DataField = 'Description'
          DataSet = frxPurchaseOrders
          DataSetName = 'PurchaseOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PurchaseOrders."Description"]')
          ParentFont = False
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 70.031540000000000000
          Height = 34.015770000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 134.283550000000000000
          Top = 0.779530000000000000
          Height = 34.015752910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 228.551330000000000000
          Height = 34.015752910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 402.748300000000000000
          Height = 34.015752910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 483.779840000000000000
        Top = 472.441250000000000000
        Width = 740.409927000000000000
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 7.559060000000000000
          Width = 75.590600000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Work Order Description')
          ParentFont = False
        end
        object frxDBDataset1Description: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 86.929190000000000000
          Top = 7.559060000000000000
          Width = 646.299630000000000000
          Height = 351.496290000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[WorkOrder."Description"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 370.393940000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Technician Notes:')
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 585.827150000000000000
          Top = 464.882190000000000000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PAGE#] of [TOTALPAGES#]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 268.346630000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Left = 203.756030000000000000
          Top = 45.354360000000000000
          Width = 139.842610000000000000
          Height = 26.456710000000000000
          Fill.BackColor = cl3DLight
          Frame.Color = cl3DLight
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Top = 45.354360000000000000
          Width = 105.826840000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Work Order #')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 207.874150000000000000
          Top = 48.354360000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Type')
          ParentFont = False
        end
        object frxDBDataset1ID: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 124.724490000000000000
          Top = 45.354360000000000000
          Width = 71.811070000000000000
          Height = 22.677180000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[WorkOrder."ID"]')
          ParentFont = False
        end
        object frxDBDataset1Type: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 246.787570000000000000
          Top = 48.354360000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[WorkOrder."Type"]')
          ParentFont = False
        end
        object Picture2: TfrxPictureView
          AllowVectorExport = True
          Left = 404.409710000000000000
          Top = 3.779530000000000000
          Width = 328.819110000000000000
          Height = 90.708720000000000000
          Frame.Typ = []
          Picture.Data = {
            0954506E67496D61676589504E470D0A1A0A0000000D49484452000001620000
            005E080600000019931E18000000017352474200AECE1CE90000000467414D41
            0000B18F0BFC6105000000097048597300000EC300000EC301C76FA864000057
            284944415478DAED9D059CD565F6FF0F430FDDDDDD21DDDD20A8084887825D5B
            EEFE7E1BEEBAEEAEED6F6D4045144441441A1410E96EA4A54540BAE37FDEE7DE
            67B8CCCEDC1E06F77FCFBEC66161E67B9FEF139FE7E4E7A49198C42426318949
            AA4A1AFE735D25B507129398C42426FF3F4A1A843FC48038263189494C524762
            401C9398C42426A92C31208E494C62129354961810C724263189492A4B4020BE
            76ED1AFF2691E2341FE3FB154D616C6E9C118D91FFC5A5CC187DC77AABEFBC94
            7C1F27CCFF952B57EC7BE23DE33E3F6D5C5A499B2EADA44B972EAA9F1D684E53
            E2FDAF5EBDFA1FEFEB3E2B2E2E2EE13BEFCAF75BF5BEB762AD6FCCC1159D83AB
            37D69BEFE289FEA7D1778E632CFA3D6DDAE8AFB9BF79B97E4DBFE4E6F9B1FDA7
            E34889CF4C0E7BDC5A04B3FE7E8198CD76F4A79FE4E8B16372F1C245FBB0B016
            597F8F49C89439937E6596ECD9B34BAE5CB9A232114CC2993367E4C7C33FCAC9
            932723DA88710AC2193264942C59E2256BB6EC92334776058EE86D20C67AFCF8
            31F9F9F8CF3AB7D73C0B10B5A7DF2C6EAD32C7C74B8E9C39246BD6AC29B21191
            33A7CFC8BEFDFB740D0ECBA953A7E4DCB9F372E1FC39B974E992701ED2A54F2F
            F1F19925478E9C52A04001295ABCB8E4CF9F2F6A9F7FF6EC59F9E9C723FAB9E7
            244EDF318D7B7F3D009975CFE5C89143B2E99E8B1620FEA467E2E08183F2E38F
            BAE74E9CB0CFBF74E9A2FD5BA64C99F43333EB3E8F976CD9B2DAFB16295AD4F6
            7C348433794CCF239FEBF69013B67DD66CD9245FBE7CBA8F33446D7E9392633A
            077BF7EF979F8E1C91D3BAFE17CEEB9A5F386F9713A09B59DF3F5EE7214BD62C
            92276F5E29AE6B9E375FF4D63CB1B0DEE0C0B1A39EB9B9ACE3B0F5F60265465D
            977CBAE7F2E4C923E9753F464BCEEA67EE3F70C0CE4062D849AF6BC05AE4CF9F
            3FE0DEF30BC4172E5C90654B97CA8AE5CB75F18FCB557DB9700E330FE6F73814
            6C52364BDE3C797581F27806AA9B355F988BC4C2EFDAB54B16CC5F205B376FB6
            CF09177098AC0C191588E3E36D8CB972E5B4CD933B771E3B50050B158CE8305F
            BE7C59167DF79DCDE779052B562E2E85B417772000BD9A356B4AC54A150D24A2
            216CEC43870EC9A183070D1400A57DFBF61A109F3C79CA00F1BC1E4C03275D7C
            363E1742CE9C0AC4050B4AD1A2C5A458B1A2369F858B1491C2858BE89A853FAF
            3B77EC94B973E6C8DE3D7BECC0B146BC3F6054B86811A955AB9654AE5225EC03
            08F8F1BE5CF607F5D0EDDBB74F0EE877FEFF899327E49C1E46BB74543266CA68
            20C4FB66D3CBAF40C102FAAEC5F45D0BDB1E2F5020BF142A5C38ECB130B70BBF
            5D28EBD6AED1F379D180C61040BFC7E91C56AC58515AB66E6D80134DE1FD7877
            2E1FC077BFCEC1DEBDFBE40840ACEFCF7A03C657AE5CD67D97DE40385EE72101
            884B143730CEA7A0C41E2854A89064D4B3162D618DF6ECDE232B56AC902D8A03
            674E9FB6F5BFEEFDB78CDEBDD0B87163A9A1E7215AF283EEB9993366C8CE9DBB
            12CEB2B30A50801A366A2C4D9A36096811F805626E9809E33F95491327CA3E9D
            F4CB972F997613B278B533CCFEB8341EB38DDB22AF6E1600A2769D3A52FB8E3B
            A454A952212FCEA58B1765D5AA55327AE42859306F9E69B0E9C3D406D2C80DD3
            92CD9D41DF95C92C59B294DCA1636CD0B081942B5FDE2E9370848B6DD4C89132
            FEE34FE484DEDACE7C4B09E1E03097351484BAF7E821ADF57066CB9E2DA26702
            C01CB89D3B76C8E2458B64E99225F2C30F3FC8E953A7ED9261C3F375CD99A989
            5D135E1395EF5C741CCC068D1A4AD3A6CDA47C85F2AA35C78735AE45DF2D9297
            5F7C5156AF5C2559F51DD3EABCF2FE3CAF6AF56A72D75D7749DBF6EDC35A379E
            B375CB1659B870A1ACD2E7EFD2773FAD879CBF673EEC7D93724D6092B3BE5CEE
            BA1FB32828972859C2F6396050B15225B5BCB2847CB1FF7CFCB8BCFBCEBB3265
            F264034067F95CF75A9DADDBB496471F7F5CF76CC988D6DA77CDD1FA366DDA24
            DFE905B05ACF1A1A207F97B0E6BCBFD745E324CEFBEEF6C5BAEB57365DF362C5
            8BC91D77D451806A2495AA54364B211A960A172FEBF38562D57CC581E3AA2064
            F2AEB75B1F3EEBAE7BEE917E03FADB45100D59BB668DBCF6F22BB25C952BF71E
            6E4DB884FBDCD7D73E2F10AEF9056236DC87EF7F209F7CFCB1FCB07BB75CD4CD
            17CE4D6EA6A2DCF0E1D882E977260A2D01D38D8358B76E3D69DABCB914295238
            E86703C44B1410FEFDFAFFC99C59B30C882332CB189F1BA34A86F4192467AE5C
            525435B8D2654A4B23BBE19A4AA9D2A5427E3440FCDA2BAFCAA8F7DE93E37AA0
            DC464D09B9A8F382065CB75E3DE97DDF7DD2B97367BB54C2952B7AE0D874CB97
            2D934D1B36C8B6EFB79966F8F3899FD552BA9A00B071BE71009F4BC6ADFB357D
            8E998DFA6FD973E4D0792D26951494EAEB25D7B06123DB07A1CABCAFBF913FFF
            E94FB274F1127D66761B07EF9F5581AE96025FDF7E7DA54BB76E067CA108DADE
            C2050BE43B05E10D1B379A3282D9CB7B78FCBF69F515E36E728725F829BD5F58
            9157BD3F9F432D82A2BAD7CB94292355AB55D3B5A92B356AD430900E568E1D3D
            2A2FBFF4B27C3A6E9CB9816E02625D83CE5D3ACB337FF883942D5B36D22D24E7
            CE9E352507F05DBF6E9D591EFBF7EF375C70C0CF5752B19F9BE6C0EB4F4F636B
            9E5DCF775129A7E3AB52B5AAAD7B4D5516C2BD849DF0FC25BAFEE314AB662B0E
            E052055FD86760CF15BD34989F3A75EB4A9FBEF749878E1DA36235AC540DFCB9
            67FF2ADFA9A5EB0BC47C6E61B57C060F1B260F8C181E1910A3117FFCD158F974
            FC78D9AB9ACFA52480D8DD3681FCB249F96E7D1709D0A8A2E66337D5DE3A76EA
            A88B5524A8890088B98DDE7EF32DF966EEDC248138940059521BCA05A2F87B40
            8343DDBE43072953B64C48410880F8AD37DED4CBED7DF9F9E79F9304E29B825C
            413F3989CFD279C9AC738AB5D1B3572FE9A0E3E510842C3A16CCD1757A10BF9E
            FBB59AC5DFCA013D8CCEF4C7C2F11DE8F5EB6846DE77B0D7F098CE2E80E53BB7
            CC2B80995EE7B082CE6BDBB66DA565AB565241CDEB50B4F76FE72F90BF3FF79C
            AC58B6DC7ECF0131C08B19DAAB772FE9A817512887FDF0E1C33267CE1C99AC1A
            D68675EBCD1288F3093A255C2C890235BE019AC46B7BCD6B31F0D305D53C472B
            6CD3AEADD4AE5DDB5C60C1B88ED0F4FEFD7FFF96CF274C4800445F206EDFA1BD
            FCEA37BF91D2A54B87BD7778166E27CCFCB9B3E798E5836B26CE1B78F37DAFA4
            82B3FEE6819F4593E6EF0AE4CF2F0D1A379276EDDAC91D0A90CC49B88A09FB71
            B9AEFF679F7E6A6E2A2E2C80D8ED3737C68C1933493DBD0001C846FAD991BAEB
            B8A4FEF5FC3F4C194C0CC40555EB1E3068900C1E3A243A403C415FCE1F1087B2
            C0BE8BE47EDFCC3BFDCA1C9FC534CDEE3DBACBBD0A1EC138F71D10BFF3D6DB49
            02B1FBCC608138A931BA0BC3F3AE69A454A992D2F5CE3BE5CEEE774AD972E582
            DE3C0E88C77CF04192401CCD8C0A3E0B531C53386C20D6B1E07A98316386CC9A
            3E4376EFDA2D274F9D4CB89400A5C49AA0DF0BD9EB3CF3FD1D9779C09A71106B
            2928F5B8EB2E69D1AA65D0971C40FCFCDFFF9E2C10DFDBEBDE908018BFF71793
            26A9993BC9DC3067CF9C56104E97B05E89D7282905C37D77FFE6C0D2ED239EC3
            F8F0E9B66EDBC62E76F6522071403CF1B3CF9205E2A77FFDEB88809898CBD42F
            A718A0EDD9B3C7DC684E037617AAE7A2BD9E60F5FCC7BA5FBF91B7E0C698780E
            705764D43D5AA17C79E9D0B993B46BDFDEAC8570C41788BF561C480CC4885DFC
            7A2E00C84EBA1F705354AF513DA2203640FCC23FFE992C10F71F38306581D82D
            0C3E63341ACF8D93F8E19EB5BA76DD330144973111F81D0E1ECF720BC4447253
            F288866AAE0CD49BA451932601CD874040EC6E7133A13844D7924A33F1BC0F87
            F79C45C02FD95F32793C8BDF75D3C33B30DE727A687AF5E92DF7AAB695376F70
            81C66080D8C6E38DF64682C9E69AC89C49EE0088EFBD57DAE9010D3572BF5B0F
            E4E42FBE90695F4D956DDBB6C965AFDF399D77DDDCA162BEF8C2279A3D7B0EC9
            993B9765493077FCDCA58B97EC7D71C7D8CFE97CBA79E5DFD93BAC23EE0F023B
            68483D153CB94482891944138819E7D2254BE5A30F3F34970463639F7229D81E
            D135649C8C2B771E4FB0998C14CE0073C1E79E3C75CAA2F73F1F3FE671E7B127
            99379F8B8BBDCE7EE0D9F5EAD793071F7E58DAEA7B0792940662D6F9CB2F26CB
            2CBD7CF933E79231FA9E7BB7DE7C2EEE96FC3A07B8EF32E93BA6F5CEC3F973E7
            E4D4E95372F4C851CB14C23D83F6C973DC79E2E7083EB2172A54AAA8CA4D37E9
            D4A9B38D3D54700C068811F619960DAEC67B7ADE2B7DFAF69102050A86355748
            AA02B1D364D884D56AD430B044A34D4A53B009D74500E0B8598966B281D8F098
            7BBEFE25E7A6C89D3BB7346EDAC45EA261C3867E5F203920E600F14C0E4B8912
            25CC719E49CD92A434780303BD2C6CF39C3C65BEB7533AC653AAFD1188625CEE
            10B977E7C0356DD64C1E79F411A9AF630CC6C40904C4A4F4B10973E4CA291E85
            237C24E6C2236859AE6C199DCBA6A66986629AE30BFCEACB2F65FCB871E60F66
            23F96A84095A8DCE0BBEDE9C7CE9B80B162824050A15B074315C23CCD9F9F317
            2CA3E2C081FD6AE21EB643C21CF30CDF2C17C0092143A5759B36E6CBC34D1168
            1347138857AF5A2D63148417CC9F6F7E46E7FB76A62DEF944FC757AC68512956
            B2847E2F66EB9621437ADB17ECA1A30AC26455F0C5336C3FE997B937BCB9C5CE
            44CF9225AB3468D4400FEB5069D1A245C0F1A514105FF7BAA038EB9F8E1B2F07
            F6ED37EBC5ADB9F3EFB323B1B4B83039FF64BD1074251B84F9051F9807CECF71
            5DE7FDFA9CBD7BF75ACA1FE9A59C7F6230E97D2E7317F4AB58B9920596BB76EB
            1672B0315820F6ECB34B96FF5C572FC0010307E85E6B6B298EE148AA01B1DB44
            DC6475EAD491471F7F4CCA57A8E0314D133F5C9C9BF0BA69118026B7E386F51B
            2C02BB79D3663973F68CFDACBB254D3BBA74518A152B2EC31F1CA15A671FBF07
            283920769A57B5EAD5A563A74E1614C8A1DADA7F8EF2C638093A917E0348EEDA
            B153962E5D2ACB962D357F61C60C191326DADDE4254B9592EEDDBBAB8973B701
            4620490A889DA455D3B766ED5AD2BF7F7FEFB3921A69F0E236038706AD256BB6
            AC5650118C9C3C7942264DFC42C67FF28982F0F70919186EBCCE9DC4FC129020
            2058BF417D9D8FD27A89E6323F5CBAF4E9120096034CAA15CFDDBC658B2CFEEE
            3B8B7073F089B63BCDD85D721C4CB2531C80924DE3CFE5112D200620264EF84C
            5E7FF5557349A0C5BAB1B93920B004D8F11D30627ECD571E97C6AC2D8F567C49
            CE5F38AF97F829F961CF0FB26EED5ADB473BB6EFB03DC033AF7A15977AF5EBCB
            7DFDFB49F3E6CDD5B2CA1B706D520A8801CAA953BEB20CA98D1B36D81A78DECB
            B3E6AC0B121F9F45CF543569D9AAA5CD2D73409A1A697BE912ACCE6B1690C582
            3AA797CFD19F8ECAA68D1BE4DB6FBF95B5ABD7D8DE07889D9BC35955645555AD
            5A4DC16B806AC69D4CCB0E568206623ECFBBC708E6A2440D7DE07E69A64A5538
            92EA40CC2668D5AA95FCF3A517EDA084223C8B08FCF4A9D364F1E2C5A62DF846
            5FD9C0A4377180060E19627EA3E4FC85C901310791DF69A013DD7FC00033CD43
            09ACB1E1D7EA01C24FF6ED024F80CA99A94E23E47308300E7FF041E9D0A963C0
            670602E2E62D5BC833BF7F46CA4421E21DAEB01698E41F7D3846162D5A6487CA
            1D48DE9B7748E3DD6435F4920384ABEB81AC52B54A50AE0FDE9B838EE6494EF5
            E68D1B2D0DCBA5B77140F819B46C4CF541830799E5E1CF548D0610B3B65CB863
            3EF850DE1F35CA14060A50DC5A7390CA952B2BDDBAF730133AD8F4270AA1B66F
            DF261BF53DD7AF5D6751F62D7A1901065C36F7F5ED2B3D7BF7322B3018490920
            3E7DFA942C5BBACC524009CCF95A2AFC1940C51D856559BF7E0369D2BCA9B9BC
            0A07195047B874D7AC5E2DCB962CD5F3B4402FA5EDA66838F7952BC8608D0862
            92F2D5A66DDBA0B3B442D188113E0FEB858BE4AEBBEFB6CBB0822A94A14AAA03
            31FFC62DFEEC737FB364F950850526CD04505AA71BF4DCD97356FECA702CD094
            29B369B1BD7AF79696AD5B991F2E290904C4681CBD55AB262012AA8F94F7DDBC
            69937C3AFE5333D30108978B6AA0A426372E0FAC02A2A381FC5A8180B849B3A6
            F2D4AF9E966AD5AA853C9FD112B223DE7BE75DCBC906949D8FDD0112DFD18219
            6B972E5D2D058BE28550AA197906FE62D2CE98D7D57A4039382E76C0A6257047
            24BD6BB7AED2A871E3140762F6D18A152BD52CFF44F7E56C7B777E9EBDCEBA61
            2A77EEDAC50E6DA5CA95439E57E66E9F9AE8D3A74DB777C64DC1457357CF7B2C
            6017ECFCA50410AF5DB35A016C82CC9A394B0E1E3C686E365F17145A2ECFC377
            DF45E7A0929EF770B21B984B5200BF9C3C59264F9A648140977DE3E6C8056EBB
            75BF531E79EC3103FF603E2B1820F60DC4235CFA60049FD143D795780F6EB150
            E4B60062D4F9BFFCEDAF9613198EA081B0209F29D06DD9BAD5066B5A91F7062E
            5DBA8C74BFAB8702696FBBB9929240408CC60698B76AD33AACB26AC632E5CB29
            F2EEDB6F5BF082C98AF38202658D64220CBD7F980C7BE0818081C540408C5FFC
            C9A79E8C6AE54F28C2C19EA656CA5B6FBC21DFEB7A70E9381F216B8F1657D27B
            20B10058F748F23F01150A25C68DFDD836325B116B80C2190A684AAB25544441
            9FEC9994764D10C398ABFB074022579AA02C80E4DC5054E7B1C6BC77D610F27E
            13CB81FD07F45D17CB51050A725AABAB55114ADE7BB48198F723F776D47B2365
            F7EEDD094088B8981040D541E7CFB284747D222D95074B385313C68F97ED7AA6
            B8C87D5D205C525CF043EFBF5F9AA9B2174CBE6F3840ECAB5C34502D7CE0A081
            76E953011AACFC5700319380B9F2D20B2FC8D75F7F6D5A300BCF81E716067CD1
            88EED7034059685292D2408CE0CF1CFDDE7BF29D9AEA2714405D1ACFD93367CD
            F77A6FEF7B65F090A10622FE00E3760662D6944D35EE934F64E6F41996C2E500
            C7E58A625174E8D849FAF6EF6B6B1E0DEE0A34E399D3A75B323E42927FC3460D
            432A498E061013449AAA97D0C4CF26988506187078D8A380723DDD476868ADDA
            B4B1C05C247256819D7D04C0849AC71A4D204623444B47C998A01790F383BBE7
            B15FB14C48D5248BA54A18966F72B263C70E7301CD500B813D70DD1BC07341CC
            7C79F349B316CDCDD2AC7D47ED80CF0BCA35E12DD6425C8EF3558B5F5C30AC69
            DEA285F9A7EBAB151DACFC57003182A9F2E73FFD51CDB529A6811910630EE9B0
            00824E5DBAC8A38F3D6AD57749C9AD0062B20658E0190A18E4D5BA483A9A1287
            FDCE1EDD65804E38E0E1CF0F7D3B03311AE1D88F3EB22A4AD6C4A52DB9B43EAA
            F2EAD5BBE1E689169B96112129B8FC78E488CD07079F087628A66F348018509B
            FAD554F97CC267B261FDCD40CC9F2B57AE2C7DA850ECDA550A8750F9196D8926
            1073D97266C892A0788367B88C23F7E73BEADC21C3473C284D9B378B6A152873
            8AE581358412C659E2FCBB803DF35EB254493DFB8FCB3D3DEFF1A474FA117F40
            CCB3587B2E3E300C6BC4F9C111F3832BF8C381C1FEEE735F1FABF80C46FE6B80
            F8C88F47E48FFFFB3F963CEFF20C1D10B330245E3FFEE413C94ECCAD006212DC
            C9ADA4BE7FFBF6ED09B9900E88BBA8D64E40900C0D7F5ADCED0CC4B8895E7EE1
            455B6B17947439BE6884043230150954051B58BA55120D203E7BF68CCC9A39DB
            2AD656AD5C696BCBE17155955803B827C8E221F09BD2EC66C949348178D7CE9D
            F2FEE8D1327BE64CF951CF21C2990194786FD6BCC7DD7759BE2DB190680B41F9
            4F3EFE4446AAB579F8D0A18439B580BDBE1BFB6CC8D0613270F040230BF2676D
            2607C408E7AE44C992D2B2654B0B0C13FF2095D637AFDB65B3F0CEE4DDDFD5F3
            6E05EEC0592CFF35408C69F4EC9FFF2253BEFCF23F80188DB8B36AC40FAB465C
            341535E2EDDBB6DB1CCC98364DF6FCB047D2A7BB01C4F168C4DD55231E34D04C
            B74834620BD63DFD9401FAAD140E1E41BAFF7BF53563927201339773CD5A3453
            8DE8C9A79EB20C89DB4DA212ACBB74D10E32297B04EB7055B0B6EE58B027D98F
            8D9B34319E820A152B48EE3CB92567CE5C5163B50B46A209C45C38B805C994E0
            355D3A19738790F6F9E0430F99BB2843C694B978E67D334FDE7BE71D59B366B5
            37609FCE408CB3C57CB36E7DFBF6B5D44E7F975F7240ECB231AAD7A861B19C2C
            F1592C5808AB246790673A4C334D5C9F0366DC3F7CB89DC740F180FF1A206642
            5E7EF1255D906F125C1357BC749B248CA381A18961B22625B70288572E5F619A
            03E9563FFBFA88555384B0059395C90E94EF7ABB023139A4DFCCFDDA5C131C4E
            57490540F3AE046B48B2A7C022395F7D6A4A3480F8BAB79CFB13DDEF1F8F1D6B
            0799144A27EE528266135ACBAA0A4E55AB57550DAAA20595317B5DD64F4A1139
            21D102627E9EACA57F3EFF0FD9B07EBD31A3B94C09D69DAACC7EFDFBCBE38F3F
            61054629255898BCCBD4AFBE923DBB765B1112EBE74AF4B142EE510DB57DC70E
            7E8B2E0201314AD288871FB20231B27448CFE4027255936E8DD937F007B750ED
            99CAD906010ACAFE2B80182291CFD4149CF4F9E7B2FDFB6D0909F4642AB020E5
            BDA6D1DDF7DC93AC399CD2404C1702DC266FBFF59625E41B8DA7B78B07070193
            75F8430FCAF011236C33FB13BF40AC636DDCB8913CFEC49352EB8EDA9ED270D5
            C2C215A37548234101833B0CD3D1F877EF49A8FE32421EDDA88D9B34B6CBA659
            8B1611650CA49444ABA083F561ADFFFDFAEB9641E0D2B89C582A9B97FCC75355
            56D8D29DF2E5F370ECC2AF5CB06021531AF842638EB6440B8831CDBF98F485BC
            FDE69B56BC02C839AA01E60FD2AD018307C9E0C183A3DA1C21B1F00EE4EAC348
            B872C54A9B73F69E1B07B9CA646B0068FE52CB020131B4A314888125BCFBF88F
            3F36EC3970E0E04D99223C87DFE1B34867EBDDBB8F1429563459052BD5819809
            C4E7F2DC3F9E37C00C550022682B89D66EDAB4D188D25D5107812326B155EBD6
            725FBFBE762B257788020171FD060D2C691E96AB5053AD308FD01608664C9B36
            D5CA9DA9222287CD530178C912FB1F7DE2710BD60512FF40ECF14F75ECD4D918
            DE18FFD5088098CA26C8B0F18D41A4E4EFDDD7AD592363C68C91F9F3E7193780
            CB1DE6FD39185C8643870DB375BE152D6F429568963853C4F3815A3F58080475
            7C7916105F7A4767CE22542FA229172B5E5C8ABBEFFA55B06001C9A620675D42
            B245C6078D440B88F7ECDE259F7F36D1E834294176172C7B9A71D6AC595BFAF4
            EB63EE89945C73C6BD52ADB017FFF92F99F7F5D7B646E97CDC93AC61E7AE9DE5
            91C71E4FD63D89040262AA55878F186EDA35F8C09EFFD4DC8DD36D9D3379CBF1
            11CE2967C077EF2457F598EA40EC34E2BFFEFDB9900B3AA8B259B8E05BF96ACA
            97760BF22C88511C9313FE39CC21026090FF9031919C56178C46EC22FDA1D493
            330622C9F8AEC9753DF6D3D18420960BE0B079D15E87284841BC1E4802714D60
            0EE6CC91D3F22A1D6773B8428A540ED5D6BB75EF6EB9D8FE6845E91832F2DD77
            6D33C1B5E1C6E52A9DF0AD3DF4C823516B6F156D89261073F9C02DFBD1071F1A
            E5E7356F09B6F39F22BE20ECF250AD15981E66BE38747C677FA0D171B15651AB
            11BF32601D49AB9E6800313F4B170B3244264F9E6C94976E6ED0F8C9DB6ED1B2
            956984E474A7548B2D27581FCFFEE94F96C3EEDC932E7383CFE63280DA1362FD
            E42418208617184A027850206F9AFFCD37326AE42859A3A0ECA8395D4A9B5B77
            4AA01F18FE80E53327350FA90AC49EAAB2F3E6CBC47C81890C2E896481C34BC3
            C6E1E0F6C1C4277F98CE07980998FBE933A4BF6963972D5F4E46A8B90F0988BF
            8E1BC901B1F36FB20090A9E0EC0788AF39FABE24C618E70D54D0538ED63F6847
            6B56AD361FAA6F6D3CCF2687988305E93AE96BC58248770904C46C26E6F5B297
            663212E190E6C99DDBC86486E946F257864E4933451CE44B5BF4184E8AB834D6
            850130A172901CDA943E90E14AB46930D993F3BF99675498C4078E1E3B6AFBDE
            31C625256EEFDA1764F05E6B86526D1409F6074002D525FE65AAF3C271F34403
            88192BE78FE295993367CA11558C5CC52865BF050B17964E5D3ACB3D3D7B5AC1
            494AFABC115C947FFDF35F2C88C63CFBD2087026DAB76F2F7FF8E31FAD314372
            1214100F1F6E75098EC30242A6A953A75AC79CF56AF9266699E3F7F217C86F56
            2ACD0592CA664A75F635365BDEFCF94C1BCEA76ABB5158FAC761D536CE2AC0ED
            37DE0616DCFECD87DFD411BE142F51C2C8E1D908446CFD4940F635052352DF98
            50B494EB49D075BA31321634A2C3870E1BFB1849F7464AE393E6C2182DC756FF
            8E12557826D08A83D9ACB7928F98B5438325E0C26549C02D3921500AD1CDFA75
            EB3D5CB95EB277E6822AA3C79E78DC681A6F578936102380DCE2458B65AA5A6D
            14789073CB9C5EF136A58CF3B6424A934853F6FDEEC469D09C1DFCC85869AD5A
            B536463C58CB4269ED150D2006E0085451BA4F2A9733CD11D61C2D1E2BEA6E6F
            39774A77852675ED5FFFF8874CFE62728226EAFCD504C4DBB56D2B7FFEDBDFA4
            5CF9E4F99A8306E23BBBDD543907431EAEA8899F7D6EBF03103830766B4DEA1C
            296DF05FE03BF69D8FDB828F98DB2BA3A59CA5B3AE0C8190D8958B3AE2185718
            E136C7B56B572D7B80C01AE5A4B49109D4672C101F31CF7791518B0A7B069FE4
            189908347BB45212CE0161FC55B04A8977B3BB44FF1A356BA8E9D6DBDB8228B8
            A872202076F31A0D7140DCB75FBF8040CCC6A5EFD6C60D1B6F226E67BC3C038D
            980BE776959400629BC3D367D46CDE65EEB3850BBF35A22AF2DE7D7BF025D579
            263119B9D3EC5C91043E58AA309B346DA6DA5E3BA95623F82C99680131194000
            31ADA0B8647C81180D1E4E0D6315AC50E19600F18BFF7A41264FFEC218105D80
            9939E31DE9DC02A78DBF5854B8408C85BC7CE9524B5B9C337B8ECD05FBC65739
            E4EC437244D01F17A7AFBF38D581D86D32D7612198C5729BD7D7DFE6B4603647
            BE7C79A58E6A0B30E7C3471B1F44B3C74040EC7C798E4B359831BA60952B68F0
            1DA34BEC67415BB46A650199602510103BB270BE47CB353104D7C488E17E5D13
            70EFFEDF6BAF9B2BE6AA6B432E9EEA27DC3900313EE2DB55520A889D60C2E247
            84358DDE8D5401D2C1198E65CA73F92C568BBDE7940BB77F128B5346F8F73265
            CA9AA9DCADC79DBA3EA58322C18F16102F5FBECC1A035B50D2DBDF0D711A71B7
            3BEFB40C0358F56E05103FFFDC73E6AF461DF2D588518AE8DCF1C7BFFCD96F07
            93708118C105374F2D03F836204042A9746B78C5EB66A2B33B490383870DB514
            3867C5DC1640ECDBEA26D8C54A68B3E21506CF6DCCE4D4AA5DCB5890708C079B
            241F4CAB24DFE87652E349AC9526D6722C9D4BB57E92C1AB56AF6E6D87A84BC7
            CC0C450201B175FB55F0208DEFFAF5EB9105EBD4A44353BF8BCA2835ABFC459C
            972C5E6CF3C73C92B1923858F7C8638F5A67E048824C2929290DC4882B83FDF1
            C7C356E0B375CB560B78C1204667E50B172FC895CB9E0B9B7372C5DB6DC6B79B
            31E2DC4F4E43A6596A97AE5D2DA81A4C9BA068F988C906C2473C6DDA34F95181
            30B3776EB87C31BFE97A8D394E89734AFB8829EAFACB9FFF6C3407AEA8CB9D5B
            ACD20E9D3AC9EF7EFF7B2B794E4E22016237062E02AA67A13440DC7E77DDCB49
            49C465D3B3E7BD52B9AA274121D581D8D570BB72C8349EBF0C38E9BE138CD9CF
            CBE10786AE12C6257C52A1A4F90404624CC3249A3CBA77F0D57E138FD3DABE67
            CD6AAD54CA962F2BD5AA5597EA356B4859D564F2E60B5CFE9858920262F7B9FC
            D9D2D714302A56AA68ED85224B5FF3107B43DF0881BDBF0EC614718C1E35CADA
            D2FFECED2ECDBBB3FEB886C89A78F8D147FFBFC89A0846B8E4D0848F1F3B6E64
            F70473C93C20AEB0F787BD968B7DF0E001D3E6D279DD62BE7BEC263274FD332E
            B8071E7CD0E222812EBB68654D90B7FFB93E63E2C4897250C71DEFDD1FCC5BAE
            DCB9AC8210533CB96C81680A17DA737FFD9BB567621C2E6B02610F4373F0E4D3
            4F4BB1E2C907C42305627E9FEC0D1AFB4267E038D21DB8322FFC190B987E9AFD
            060EB0F340D0D35FF3D0140FD6315159B2669102F90B5805D255EF0D9FECE27B
            BF33589E91254BBCBE486E030AF84D6BD5AA1956D5567240EC36A8D332B969D3
            5AC6C7351B4C5C5A8F0FEAE48993F69E899B85028479F2E6313384962AF4D4AA
            54B1724449FAFEF288F1434380FEF46F7E2395AB84CE771B89405A0E15E2D773
            E6CAC143072D6BC2378F187FE1D0078649F9F2156ECBCC895B0DC48985FD42E6
            C1FE03074CB3A22BC7FE7D7BCD7D71E8F021A3BE04345DA18CEFA5CF81A72AAF
            6FFFFED2AF7F3FCB3FF637C7D1CA232620CD333E50E061BCAE6B368A55E6F8CC
            967247A01737614A6AC460CAE2458BE4F5575F93450B179A66CE1CE12BE68C02
            7670B93C306284F16027279102B113DC74F42B4429217B26DE4BD1E92A0EF982
            9D6DE8F0072C65158BE8EFCFFED5521D1D3DEEAD01E274E93DCD4075A3972957
            563A77EA6C810740C65F4767F7784018EA48CA08298620AB01533C18FF58920B
            990C10A371189B977E06C4DBC54B1437EDD6A5C7310EC68C19B2596F6436B863
            64B2565067CF59BA11658E77DED95D4A942A1971627B3025CEBFFAF5AF02668A
            445B28EDC52CA451283CC469BD6DE35D651D1D137ADFD7C7DC31A192EBDF0A49
            6D2076E2326A38ACB87800E5156A6D2C51A0D9B47153423764DF75C7E4659C10
            3EF54603D539F617A08E1610B317A74CFED2B2655873D6358D3787164109218F
            9F206D4A726940443F6DEA542B2CA175DA0D4EF2CB96D25AA62C9CE477999BC4
            5F2BA9680131FE624ABF47BE37D28A3ED27BBBD3382B0685933C64D8E8E0E140
            5EFAD70B566BE0ABC8DDD29E75DC0C245A57AD5E2DC1E795AC78FF8997A2BF15
            9B2F1ADA95BF9E758C95F2EB8E1D3B5AB70F16C0F5D623F5887CDD9DDBB75BD7
            04A8F830CBB378895EF87D36679DBA756C3269DB12A904C3BE06D7040425B752
            58670A6C468D1C298B5513B07C4A6F334CC64831087ECCFE8306FAD54A524B6E
            17204E2CEC235235D19ABE9EFBB5CC9FF78D69C72EC71D71BDE100CEBB7BF694
            5E7AE1E5F073D9458D6B42BFC898C0BFB97AF52AEB33E880C4FA3DA64B2BF7DC
            D3D36203FE0A292215A8303FFCE043EB6348C682CB6EA2FB0D9A396782C292E6
            CD5BF875AF450B8891FDFBF6C9A7E3C79B6282B580382BDBD1C292123B60407F
            C9AD97C3E489932C98EB94BC546995F4B7E7FF6E75DCA925C19438C393408973
            520B4905DA74BD91E192D8BA698B5D12BEA608137867F71E32E2C11152B274A9
            88B4E2DB990613AD08F2A5AF544B4A9B3EDD4DEC6B8C139F2174A4B4B8BFDDE4
            7605625FD9B471A34C98304166EAA58F2FD9356375961BEE09DC005471E5F6D3
            91229AEC6B8C098D981E72172E5EB2E03073C73967EDC9121838789099E0F17E
            40305CE1330818BEF5E69BB267F7EE84AC2A8477235684453A70F0607B1F7F67
            2F9A40CCFB536C3676EC5899AA9622EE23DF46AAEC2DAC96EA35AA4B2EB5E877
            EFDC65F9C8FC5EAA013125CEE1F4F08A9604D3B30E2026FF2FB920207DE96057
            C3474A10C6B79125EF5AB96A55E9D9F31E0B1A84D23031B1DCCE40CC785E7FE5
            55CBA7A4F3AE0B5438EB8740221B0A6274086FA22D89DBD88422BF04200628A8
            60F4D04E2EB5B1992FD4712A64CD2A3DD4047FECF1C7ACC43839892610E33A41
            F333E6B3DD7B125C7609C437050B9A023360C0801451B600DF0F46BF2FE3750C
            A74E9EBC697DA018A090E2C1471E96410AC481D62E9A408C70F621C182A58D66
            B79C015F8E6EBE4349E08AC76812EBE6CD5314F50B625F8B8644837D8D283801
            0336C502D50E9810A7115EF3667790D1814FC8DA6E879957793B03311B8FFE81
            ACF7A6CD9B2DE29FD19B46C7B8B9C44865EA3F68901D764FF94BE4021061AE6F
            DBF6BD6D6EDAA9874A421E6D20662E7029B09782295D0F567051FCCF33CFC8EC
            99B34CC374F188D40262F63DE95764CCCC9D3DC7328C1C78394021BD0E422B94
            90DC41F48E0B56D8FF90F0C380469CC675CA76A5CD801EA5E0301BC2FF1C48A2
            0DC408F9CD3367CC944F5433C6C70F27B36F7D0199499C03DC7854A33A0BD2AC
            9C1810874783492005AD981B9045F4ED5E7CE6EC192954B090B550A14343493F
            C511FEE4760662D69416E7933E9F6826F44135B5125718E1B303D0060E1C2095
            AB548D4A970ACC74808968357EC9C68D1A4B9DFAF5A4B06E62CCBE605C41D104
            62D608DE81654B9698F9D9BA6D5BCBEC89465103CD67FFF2C73F1AE8911DE00B
            C4748380E50EAAC63CB7C83581B00FE9DA4DA60025FDE9BCDD675C977202EB8D
            1A37929EF7F6B21E72D1A04145DB45E1193D72A4116BA54B9B2E216BC98A3874
            0DCA962D67F341DE6E30F9D52901C4085683A5B44D9E6239E488DBF7C9597131
            208E908F185F19EFBB78F1620BDCB9468A6C8C0C19324AC58AE5A54FDFBE1654
            09C7CCBD5D83750973A9EBEBA9B27BCDAAEC486373116357B8438A21F4A4F411
            A3D3722402AD2887E6A3316364FDBA75563493376F3E23536AD0A081F9A5C9C8
            0904F8D10462FCA61F8FFDD8D291B2AB15D0B173272B28A07B712402C7F6027D
            26A5E4344370C16AB46FEB945CB28455B2DDD7AF9F5FA088361023642D8C5505
            8435E75C33DF6ECD792EE0DBB2652BE9DDB78FAD7920DA01BFF3A0EFFBCDD75F
            1BA6300F277E3E7153C3524B11D3B9628F41347547DD3A415DF82905C454E4AE
            5EBD4671E1237355D0DE2990BF3C06C4110231E427682BF4D0E240BA76F2CE5C
            22D3A2BD9A4923D45CC26716AA461808884989F9CD6F7F93AAC14F34E1F1E3C6
            C9C4CF3F975D3B771948F8BA69288EA10887D6496DDBB537CE8DE4BAA7F813FC
            83B883664C9B21CB962D9593274F26949466CD9A450F4E25D3C400C1DAB56BFB
            CDB089161043CF3A75CA1473516DDDBAD500884B012AC4060D1A5A7EB73FCE0E
            7FB269C3461937EE1399A5DA3F73EC8275EC09C645109471B2BFFC6507A40410
            932530EDABA97601E1228AF7696FCFBE672E59632E46CE111DAD8BF8A9D44C76
            CDF7EC31570880B66CC9D29B8A264CE1397FDE52E8A802EDD5BB9782D8A0A0F3
            F6530A8811FCBFB366CD94F7478D3685C1D55324975F1D03E22874E8D8AEE6E3
            DB6FBE65B9846C74C4750CA084B55C85F2D2A3470FA3BE84743D140904C40D1A
            3594471E7DC4C0235A4C6C569C912E79EE83C44247922D9BB7C8183555399C00
            643A2F8782E7DF3D79A61CD61AB56A49BB766D2D8D315FFE0216BC701D16128B
            2B13C52FB97FDF7E59F4DD42EB8F47EEA8F9E17D9EEFE91A9D539F5BCF684661
            B9F3E7A288148899675C53F02E4C9AF8B91D6882334E33C48D4040BA65AB9652
            5FF753E12245ED92E68B2C9BA4E6D5B43B3D2F3CE7D0E1C3167DFF4A419EBC59
            9729C1EF397226F653EF3EF719B783BFEABA94006204C563B402CD6C051C8A9C
            D2F8B090394D353E4BBC596B6DDAB4D1B56920050B17F2CC81828C2F81975B47
            CECBC58B17E4BCEE7B7CEE1449A00DC3D971D14BFCE5141D4FC0EB820508F147
            DFAD16179F156C96524A023102FECD983EC314142A015DAE7D521203E2280031
            07879C4F1CF44B162D962B0A4C469FE9F593B200D5F47DF1E575EAD225A4B106
            2A714613866C850C05CBD88800883D4C76698D689E4C0F0A6830FD839A535DE7
            6FD58C9E306EBC99E88CD5B7C2C8F1EE12602A56ACA8F9F3B8A0E0A52EA50050
            403F8B7FB34200341D2F187DBF65ABAC5FBF4E0FE256D388D10CA1434D9FA881
            239FCFC18176B07D870E56F8E3AFBA2B5220E633D7AE592BEFBDFBAE7C3D674E
            42475F5F970CDAB1B5402A5C588A172B2EE5CB97D3AFF252AC44719BDBCCF8D3
            F559548471E11CFFF9981C3E78C88A8556AF5A6D66FF212F083B1F2C5FEC37CA
            66A119EDD9AB97559CFABB30530A8899AFE54B97C9D88FC6180B99CBE3756371
            1944CC432105602C03DC4610F110D0CC9337AF75AF7159178C0DF7DEDE7D7B65
            D78E1DC6CFB14BD79C00989B5FDF4209B384740EEB356860C1C1464D1A87E402
            496920B612E85DBB2C8E04813D591E4852965A0C88A300C456AE7AE4888C1DF3
            916DCAA33F1DBDC90C39AB1B2C67EEDCE6CFA37373393D8CC10672020131E303
            C808D6042C900920AE5080C3824989798F4613AC303E5C07AC3D451E1C2C9EE7
            1BA830721B1D278007D8972C59420F65711B3F9FE5D97CF8D8CF1B1F03AE0E4C
            7E00D8389D131171333FA019804E060135FDC194BD47038801CB575E7AC94028
            6DDAB8042DCF8D8DF15A9EA8FEFF5C39759D4A79383C2870E17D33C57B40E3DA
            956BF6BE5812ECA31D0642DB127CAF8E00C831ED010ACD5B3497610A1275EBD6
            0DF8AE2905C4B63FF502A1B089330F21FEA9D3A72413956E8E42D6AB199B699E
            21BDD11B601502CCECDD4C993227A4E461F99C542BE3D0A183B277CF5E39FCE3
            61B310AC6BB2370D0C814A006587E229524DE988DE422D8F3C216668A43410BB
            7D82623256E7071E67E63F2937520C88A3D83C14B27422C9CB544B7009DD4C15
            9F8706472417F389D2CB60D37A02B1AF39532D31D17858F3A26BC5E2E37BA450
            A09D9AF7D97384569E4C4EF57CDD70943FAF5CB1C2C08591C579B5195FF7097F
            97CED13FF25E3E97133F71CDAB453B0DD37EC7FBEE1E4D987CDA383377696703
            08970E225A8E44C3474C97085A074D576DE7871FF658643F4D22E634471CE5CB
            A56D739188ADCF37FDCB953DFBBEAF9B070089A024450B948F27D720F7A63549
            412046E84E03D84C9A38D15A6851AA7DD5A75D148B09C5817B1FF7F7BEFBD6CD
            816F3BA9C46BEEFB77802E566657B506C95B0E875CEA56003182A540DE3555A8
            D41FF89E072731208E2210039444933F18355A366CD86087D8A51B39B6B9E62D
            5B5AE0AE96825DC62002778180D87213BD2660A4C2FBE31AA8A35A167E56CABC
            73E40CBE679F13029874EEC07748C10BBC14CC6F7A6F9A931B77429B20EF01F3
            056977C1385FB3AFBFDAE34B8432F2BA5917B87BBA76ED6641B2602D8D680031
            F3BE6FDF3E33CFE7CC9E6D117DD722CBB7AACAF35E00EC7FBEAFBDABE78513D6
            D6BDB32F00E18EC1EFCCD8C8C069D7BE9DB9378279DF9406628434B6356BD7CA
            D4295F595F37FCDA8CDF5A45F11EDECF4B787FBEDC7AF3E5BD9800A338EFE59C
            78CD591FE60D46355A9911F8A5D34DB8C542B70A8811F6C9177A5191EAB9EDFB
            EF4D31F3F5EBA708108F79FF438BF6FEB0678F815EBA741E8ABAD3674EDB04FE
            FD1FCF4BB5544AB74218D3523D346FFEFB0DF95A0F505A1D1F89D738FED13830
            77E8E24C655D301A87AF6052029C7470A65B83A3C664D1F103E227EBD6FD4E6B
            4E1A0C510F40FC861E225AB324D7A1235AE2809874237C8F0071A81AB11336D6
            BA75EB1488672BD8AD3096317C7D67BDDCC52E70E1B4227F80E22E3223C7C154
            D50DCA86C51D01E5625B05A560F2467D85FE727F7DF6598BC4F38EBE405CAB56
            6DBD887A4B976EDD824A5FC3F7471BA185DF2EB41649070EEC3740769D7D6991
            15E7E3DF4CEA7D7D5B26DDD4A183B6EDFABE804DCD5A3555FB6B6FCA4C91A2C1
            576B0230AFBDFA9A4C183F3E4920864AF3B7CF3C13F21C2616EBAEAC56D05CBD
            7CE12EA6F2EEF061CF9ABBCAD3A4D6DC8D25610EAE5D370DDA51E672E166CB9A
            CDFCEDB444A34808D641DA46459297CEFC52B108791017E931C8EE75BD1907F3
            44FC85822C82A291D2B9B2A6E484738EA77C31594E78FDC5093EEF2B5E2056EB
            6EF09021D633326220FE64ECC756FD929C46FCA767FF725B68C4EFBEFD4EB21A
            31666EA81AB1BDBF2E20D913F0B6E243C48796C1A7FA87A923BF9456F3B49549
            17804BD6A311BF211FBEFFC12D03625C1300310D18C30562848DCE9849C3A26D
            10A0F783774F247441F1F24CB3919203E3343EDA227FC6B70CA7015D18F06333
            C650E704C2A27F3CFF7C921A717534E27B7B5A1A5CB0B9DFFC2E3491B446A22C
            79F5EAD576F1F896B0FA6AFDFFC173ED79D19BF8AE11F62555838D1A359676AA
            B9D27C970E28A1148BA011BFA14AC7A4CF3F4F1288D1AE9FFAD5AF22D28813AF
            F9D6CD5BAC00032B61EFDEBDA6E4DCB4E6BEC0CB787CDE3FF11C004810BC3307
            4D9A36918A952BDB1C44DA74C069C454EBF9D388A1D48C5423767B04C0470307
            1BC82F4EEF755FFA6AC4FD060C904143064706C4687D7366CD966FE67D23470E
            1FD61BED8A825B5A6F2AD20523B4A6754834163D5C41ABDAB4699335FFA3FD8B
            EB51770986ABB8B4A6A972C829510E95C21150C177081893DA84154040C20941
            190E37E955A4DC1039F697EFCAE2E19698307E82118A3B133625842048A64C19
            2D0588CD87F5923504C27D7FEF40F478175F3B771A1843864E2EEA61DD238083
            DB886912B95D78D72C46B45FC0825DE5CA57902A552A5B6A187FCE9C393CBA45
            321E280A21ADC8B23B8C46F192AD55B9F265AD38002ACF50A956F189F3AE2821
            98A3BC2BE5D8BC278078EAE429E3E5B87CE9A299E61EE0F1320C66C828F1FAAE
            79F3E4B1035954B5DE12254A4AA932A5ADF71A1A6B38F492C42B3089F1DDA39D
            3A2046786F97F2174D963C2E5BE6813C60D8C8E870BE6FEF3E4B4903F0CE9E3D
            6767E1C2C58B0999459EF4BE4C56FC00EF380C7E5890B822F88EFF9F6067B4BA
            BEB0E748C1031C6174231DD1653B19A5AD7E16CD50A3551D88108CA5088CDA03
            F6049FE7297FBEEA6D5C9CC7B27E280A0AA4EDFB05622675A71E36528DE0E974
            87E99A378A4CE70A4CACD4ECDCC00290880F31076090C6DB5DF7AAB77494BCC4
            72DE149B70398F019C8DEB37C879DD6CBE1BC7682275D3915EC5C182A4C41F10
            9BF9B478B1AC5CB952CE9D3B6F7F17179732FDC0AE5CBE6A4D5DA1EB83258A54
            AB8C51E695C58C677FECD8B1D30E2A079303E0FAEE91936C24FC5E5F2979C639
            73E692C20A4A15158CD008E9A59736429E670E016E048F4F379DD5FDB32F48D7
            23904A264AB1A2452362CEE382D9B56BA77EEDB6F7FCE9C84FA62D9E3D735681
            EAA2A7E100CC03BA9EEC3F6825E1ADC5F7CBDE2B5DBA948D237F81D07834120B
            17A1B568DABDC79BC571DDC3FB614D5FE30CF0B15043E972138A9C3F7FCE2EDE
            9D3B77192E4088CFDC9CF736DC65DD9967D2F0B81401BD3CF9F2D925C41E2C51
            A278427FBC680AF0450FC1EDDBB7DBA5E9E98E92CE5CD65CCA94CBC35DC11A44
            A334DF09608CE544B716324938CDEE52CEAC8A8027C5AF6C40CA5FBF40ECCB4A
            9F388094D0C5D94BE49C5AC2A0AF7AEBD309FA2426E449E77555A4F749990955
            2CC0A20B9BB8379F9B32A78507FA0C97374AB0C67284CD864FA179711D4A744C
            992CE93E831DD4688BA561A9758446745137BC2B6238A99ADB39AFC6963EBDA7
            733115736848EC1934265C07D1B008B8E02E7AB531DFF9F734A28C4BC8538E94
            2FE2CA154FCAD945B536786FD758123F6802E1B6B71B781AAF39CEFCE3CECAAC
            9760863015015F717CB8E66F4DC22592CE5B0999925D3578679B07FDBAE46DAA
            7BEDAA27F3C5ED3B0BD2E182F29E0DC6449E315D37524A5C8AA1CD0D78E5937D
            C45A908AE7DC07D1125680F39C78EF21AE435030C0EF178863129348C48105A4
            2E2979006312935FBAC48038263189494C525962401C9398C42426A92C31208E
            494C62129354961810C724263189492A4B0C8863129398C424952506C4318949
            4C6292CA121088AF921F18158CF624CDA68D4BE3AD3EB91EA5E7DE1E62042771
            692C81FCAAE55C472349D8F30CF7EC68E63F063D8208BA2BC7242631094EFC57
            D62908EF3F7C4C8E9E3865C09926822A30003D5DDA382956208F64CF9A597E3C
            76528E9D3C73A350E49778D01D05645C9CE4CE91550AE4C92967CE9E97BD3A67
            578C003C82DC59ABDF17C9903EADE4C89A45F2E5CE2E59E3A35B19E74F286081
            D89BEF080518948847A34C3A2631F9250B0535C0157D2CA325FEB9262E5E96EF
            566F918DDBF7AA9677DDA395853BF8CB572453C6F4D2B456452951389FACD9BA
            5BB6EC3A607482DE81A4C2944626099575E9D24A859285E58ECA65E4C0E1A332
            7FD516B970F192640CB2234672CFC662C89A3993942C925FAA57282185F3A55C
            2939800B613B948794EF42E47DFCE831AB9243006268340B162A28458A1495FC
            05F2DBF7709AA806927D3FEC954D9B36EBA576DA78292056A27C3C9212652714
            9950120F6F04E5B91C2A7F5E39CAA5A90AA33C9B4A40B87321AB0FA7AC9FCFA2
            3C18AE06AAAD20A20986F6116585D271BA6CD3A8204FDE3C46191A2A9BA0EFF3
            28D3A64499CAB8325EDE8760DF81DF85F09E318108C64FECA630C031B686027A
            36D83F10525102EEEFB3E81107D31972D3FA7B0D4ED7D289CA39943DAA1F4DB9
            4B6490BACA37DE9552E72C21F04D503A6F65ED478FEAD93862740F3C1C2E8DAC
            59B359A76B4AF70B162C60940AE1F067F8675F3B7741267FBD5CBE5BBBD534E2
            48CC63802973A68CD2A3555DA95CBAA87CB37C932CDFB8C38884F8E094E25C48
            49B976CD3365E91588EB5629236D1A54976D3F1C94CFE72C9373172EE8C5137E
            4DFB352F7D608E2CF152A54C316956A7B2942916194F4152C2B21F3B76CCA80E
            6154A3953CDC0D17BC9A70C2B6F03269B186050A15928A0A2274FE8066331A6C
            56BEE319FFC93819F9EEBBC61D50B3766D6BA9DEA2654BC99B376FC4CF873407
            9ACB2F264D32D62C4A61FD719018B398784020B7822FBC010D1B3796C6FA056F
            4428E78179FE6ACA57327DEA54C9992387D12342D31A48E8FD46CB259ABA2E59
            B4C8BA62F4EAD3475AB56E15167F0A9711445670EAC24C065F778FBBEF0EEA77
            691640AFC1711F7F629719A5EBD604C04D43006F236EBBD3A74F19D3DE134F3D
            65F497C9095C1EEFBCFDB64CFAEC735B879B4892D2783ECB8ACB7D08FB292D77
            EC6FE2036917BC3DF2BADDD94D060F1B6624448184B1EED9E56972CB9EE1E282
            F2F2BA0FD501FB8239E072AE56A3BAF56FE46C640F91552F20104F98B958E6AF
            DC64C0903602203EA7409C450F71CFF60DA55AD9E2327BC97A59B2FE7BB97CE9
            8AE09C48FB0BD488AF7AA70CF741836AE5A543E39AB275F70119377391CD5D7C
            04407CD54BB798335B16A956AE84B4AE5F55CA952814D5F1F3FC552B57C9D773
            E7C89AD5AB0D28E2E3B348DE7C798DC8284F9EBCA609B334D4F09F3871D23403
            A8104F9D3A693FD3AC790BE310AE1485CED3108C1F3A7458DE7EEB2D7947BF8E
            FD7C5CCAA936DCB55B3719F6C003D6CB2F52418B83A18BFE743449E5D0403CE4
            E83B7D8F81A767DD65032B345180012953B64C4217EB6078A89DA089D36861BC
            8218DD897FFBFB67A465AB56017FEFB25AA66BD6ACB6EEE25F7EF185F125C0B0
            3678E8609D938A215B0A689A74E0787FD428BB98868F18A1CF1A1AD4EF427233
            FE934FAC11035614A45FD058D2FCF626CD38B935BE76D5D8DA2A56AA287DFBF7
            B7F94F4E201382829686045C87197D5C01B8035D4BA69D3BB6DBBEC1BA806427
            079CD4D0F55EBDC18F73F1D245D3DE694B453BA640E44B30C941FB39F5CBAF64
            F5CA95C6BC48FF47D62D876ABF709E73A1417FC9BEA0B309AEC892A54B499326
            8DA549B3E6C6B2972148ED3820104F9CB35416AEDE12B1467C5E81385E81F8EE
            36F54DC39BBB6C832CDBB0FD8646FC0B0462176C4423AE57B5ACB46B5843BEDF
            735026CC5E226769BE188946EC05E21C59E3A5AA5E5C2DEA5691B2C5436F5B9F
            9C002E6B157C27EA815CBA788911D254AE5CC9F89BE9245CAA741933C37D099D
            4E9E3C65E631FCCFCB962C968D1B379946069840B85DB97265BFADE00309876A
            FEBCF9D6A20A462BCC3C0E602E3D000F3DFA88B46DDBD648642211A82DE9243C
            F2DDF7ECCFF7F5BD4F1AA9766BD64D226E6107C4A71410F6EB05B473FB0E63CE
            83690EF7C07D0A860022CC5EC190EC60E24E18FFA97109E3DA78E2E9A7A449D3
            A6017FEFF2A5CB66B17CF2F1C706A0744DA951A3A6B5EA82079BE6A3A108972A
            1DA53FFEE82303BBC18307CB7D0A8AC1089F8DC5C2EF42688F360DC13BE6B86F
            A792E4C49174C14C071DA63F9638DC09CC3B96117273D7734F8306FE8D7759BE
            7C8554AF564D3AEBA54DEF442EABABDE1655888B4501D668C3FE9808991FD619
            DEF0850B16588FC2BAF5EB19A56C49B5465050E8DECDE763214093CAA5BE61C3
            7A55523C56429B76ED8C07BD7CF90A41C58A62401C81FC928178DEBC797698B8
            ED69F8498B223AE7C2630B756172262F9B140073EDC53171F12377E9DA55060E
            1AA4001E9CAF3129E1D0A1A57D317192E4CC95D33417FE8E8BA2C7DD7749FF01
            03CC571C8938207E574D5E4CFEA77EFD2B69A3009F20BEA720CD8DC6A168915C
            140BF4A2A0B7DD962D9BA59E1E4E34492EAF60386E01E2CF3E9D9000C48F3FF5
            644840FCF1D8B1327DDA344F6BFBF87803B241438798C5100AB5A303623A9503
            C48300E27EFD82FA5D80789C5E08E3542BA6CFDC438F3C629A1F5A792819B0AE
            CB47A00BCCB7C761E2DFE7EFE14766CFCC9D3B571A356A2483860C316D3BB9F1
            38927A7F3806D736AEB12993BF348E71DC40EDD5EA8357190BD19A09A7BDD14C
            15CB00BFF1F7DF7F6FFCEDF4BBCCA356E5F0E123A47DC78EC60B1EC47CC48038
            5CF925023134955BB66CD1CD3BDA3A19142F515C7AF7EE236DDAB7B7604328B2
            79D36603E2ADFABCCA55AA5867EB50DAFE241634ED975F78C1DC25ED3B76B08E
            0A907DBFF7CEBB66720E1A32481A346818117FF10D207E4B4DD7EBF2BB3FFC3E
            28F78013800862F6D12347DAFA605EDF736FCFA07C8E9100F1FAF5EB6CCD3097
            AB56AB6A00B56EED5AF3A10FBBFF7EBB4461B90B46A205C4B56AD5323F2F81C3
            D492FDFBF6CB3B6FBD2333674EB78E410F8C1861FD0EC315E666DE37F3ACA337
            B1129A03F71BD0DF2EBD400284C28B4E7BA933674E4BEB366DAD214530C1BB18
            104720BF4420263362AC6AC280096E045AB9100C0B270B006D00DF290083A600
            A8874BBE7FEAD469993C699205677011DC3FFC010B207169BCFDC69B7628BA74
            EB2203060CB44048B8E2AB11D35BEC37CFFCEE668D3808C16DF2B7679FD54B62
            9374564B60D803F7FBF5753A891488690746D0AE779FDE16B8A4A92FD90B5C24
            5C5A646104C30D1E2D20A643CF634F3C619F9B92FCC7FE04827C2EEAD9B36749
            93264D2C9650A972A5B0C7439C048BE7C30F3E3037C4238F3F2675EAD409C9E2
            C05D81864C5382605D7531208E407E6940CCF3BE5BF89DBCFEEAABD67584F64E
            7DF5B68F34D006A0E1CB8D24BD8C76471FBEFFBECC993D47EEB8E30E79F2D74F
            DB41C73541706BCA942F4D13FCCD6F7F6BFEEB70253110FFFA77BFB55657A108
            D1F3E7FEF69C2CF96E91346BD9C29A5256AB1EB86F634440BC6E9D0531B76EDD
            2A43860E91E6CD9BCBFCF9F3ED52A56D59AF5EBDEC420D260D2D9A40FCE8E38F
            077D01445B802C80187FBF03E2A16A1D00C4E18E67DFDEBDE68B9FA86B84F5F5
            F46F7E1D94361CA9C4803802F9A501F101D58609167100E91DF6F8134F4ABD86
            F5ADA54B6A0B9BFFDDB7DEB683DEB77F3F79E4B1C72CE881FF6DB102DE4B2FBE
            6051F0C7D514266321DCA060348098B4ADBF3DFB5759BE749935A5BDFFFE07A4
            72D5CA017F2F1A40BC79D326193878907E0DB640D5E851A3E4CBC95F4AC10205
            A4FFA081D2EDCE3B03FAAB63409CBC9015C45E649DEAD4AD6B401C6947EC6024
            06C411C82F0D886938899F9143DDB96B1779F2A9A72DFA9F9AC2B623FDE7F557
            5EB556E8458A15350DF3EE9E3D137E062DE55FFFF8A7B904087E10A92F57BE5C
            589F170D20A6ABF35FFFFC17BDD8F69B7F9D2ED95C6C81241A408CCFBCFFC001
            E60BE52C2E520BE70335A357AD5821B56AD7526D7998D46B50DFAF8B2806C4C9
            0BFB831441DC1DB8C07091B550AB87828D949418104720BF3420A683F4A8F746
            59BEE720D5AA060F199AEA2D8CD078714BFCFBF5D70D6CDAB46B6BDA5ECD9A35
            137E8654BBB1633EB2220C7256878F182EAD43F4EB3A89D4478CFFEFCBC993E5
            BDB7DF91FCF9F3C9C38F3E2A8D154C83A9308C261093AD418103403A7BE62CCB
            31A6796EA72E9D65E8B06196C9909C440B886BD6048853CF479C12404C1074D9
            9225F2D20B2F5A77F8E62D5A48AF3EBDA569B366516D3A9A5862401C81FC9280
            98E4F7575F7E593EFAF02335B54ADB86A5CD776A9796635E7F3AEE534BA5CB14
            9F59863F34423A74E87853F92E41410A4E468D1C251B1490886293A6144E79B5
            03620A12D8F27FF8E3FF5AB43D90005E9444CF9B375FA64FFD4AC7FDA374E8D8
            C1DC01850A05D7BA3E9A404C90D5E5E0329609133E95B11F8EF16472E8FCA0A9
            538E9EDCBB440388CD97FFF4AFA4B4EEA7D490940062CF7C1EB6801DC1D0E36A
            ADD5564BA369B3E6668551C4447E7B8E0802C649494020FE6CD612F976D5E6E8
            0071E68CD2B36D03A9A2C03267C97A59BA619B55D6FDE281387D5AA95FB59C55
            D6DDAE408C56F9C23FFF6939BA0D1A34308DAA41A386A90EC4EBD6AE93D75F79
            C5722F1B346A64AE02B4E1C4E302403F18FDBE557591B73BFCC11152B152E807
            CEB7A083BC608FE9D9D2E6DAC351E053D011E7C915A53CF6F0A143E69FA5E0E4
            988211452004C728D10D760EA309C4FD070EBCC917BC73C70ECB7D9DFAD5542B
            B71DAC1715C51E49B9282205625C48E4349729534E2FC4C106C456D041476B7F
            BFEC98FC745EC9B2A1343E1C5E861B8F4B1920A6CA72DFBEFDE6A2983675AA55
            4466D64BBF58B1A296A659AD6A3529A5EF4CCE3D9C1519D26790F419C2EF126F
            73E20F884F9FBD209FCEFC4EE6ADD81439105FF00071EF0E8DAC6477D6E2B5B2
            78EDF772E9BF44236E58BDBC746E5A5BB6FF70483EBD0D8198F4AF17FFF582CC
            9D3DDB024C03070E921AB56A86FDBC6808451233A6CD90D75F7BD5B4CD7B7BF7
            52601C6E5A47524231C35B6FBC697BB0CF7DF749D73BBB055548E12B0031BEF2
            8FC67C245B366F9612258AEB812AE2E19448DC9E3E8DA7BE0373F5F4A9D3065A
            59B366B1687A976E5DCD240F0548521288D92B0BBFFD5646ABD5B072E50AA953
            A7AE5D5610EB644A5445162910337E2E452E772E43486FE2BC97963F24B61268
            15F29DF12F53A453A468D190D6CF57520A889D50B4B466D56ACB6F277DF0F0A1
            C3F67E905F415A54A04041AB6A248FBA62954A52A27889B02F9600EC6B976481
            82F0BA6D3FE82DE101E270E92A2FEA66CA942183B4AA5F55CA142D20CB36EE90
            8D3BF606CDBEC6BF024E57BDF5E3940DA6B636E7A62C9D2E7AE53245E58E4AA5
            65EDF77B64E2DC65B71D109306F6F28B2FC97CD53C5BB76D63556A946CA6A6EC
            DEBDDBCA9927A9964ECEE60323864BB3E6CD930557F2764971A3A8A1BE6AF5E4
            78865ADE0B102F983FDF381F707760DE038AB6925E821F276ECF5D815340010B
            002B51B28405F73A74EA64AC70A1F80D531288DDBBCD9E39D332290E1D3C249D
            748C7D759D2B57A97CD359891488C9F706F00F1C3C2885BC6C6368B912A0B2CE
            55C85190D3442D0AF2AF4B45909190D240EC84544F02B4CCFD9E5D7B8C99F0E4
            891316DF20E3A87091C252413FB37AF51A3AD795A464899256C21D8A04E023BE
            2A077E3C2E474F9C4E60370A57A8624A9B368D14C99F5BB22BB81C397E528EC3
            471C4A59A4CF7F45AE07E217B96582360F5F30043DDFAEDA2293BF592EE72E5C
            BCAD8018F38A0004079500C48041034D5B4AADCB0CBF2FE43B98D3DBBEDF66E5
            CC231E7A508A162B96EC988E1F3B2EB3009A91234D0B7BFAD7BF0E0AC87C05B0
            C20D42F608BEC076ED3B48CDDAB512DC12FFC13561C43267AC1066D7CE5DB263
            C776239F2140079317AE89600355290DC40839CEA45FE182C2870E17468FBB7A
            48411F2B235220E61DB840E3B3649156AD5B1B55A9951407E09A70FF065F4831
            B544EED0B9CB19462191EFF36E0510F339B8B128E587340A9AD6ADDF6F95EDBA
            6F772B481F3A7C482EE879CF9B2F9F2937EDF4A26ED8B8514845520189E101E2
            63274F9B466CC4F011A21FE4F03C878D7FF59ACFC3FC3B974C13CE129F590AE5
            CB69BF77E4D809B9A01BD46EE134918F2B3CB9410C9F2F5776C9912DDEFCE993
            BF5971DB013166E43F9F7FDE0E683DD526870E1B6A7ECED4026258BFDE7EF34D
            3BD070BA927D705FBFBE7E418DF9D8BE6DBBFCFDB9E764C7F66D16B0BAEBAEBB
            2C7812AC381FF17BEFBC63BCB85486612138B3DAF77A37AE5DFD4C98BB4EFCFC
            B3B977162E5C687C13E7F46092E1010F41E9D2A583D28C6F0510E346D9B26993
            FEECDB56C24E0E2C9A67976EDD12CCE64881183F3D600FF31BCF2E5BB69CA44B
            EFE576F007C46E5E75CF315F59F4A288A45CFD56017162018B7E54F0C55571E0
            E001F3CF6FD8B041B66EDE62E7AC6CF9F2D24DE7BB53E74E4173A3F805E20B17
            2FCBB2F5DB8DDAD175E808FBD826F0875E4FC0CE609F660113DD8CC50AE69526
            B52AC8C5CB5765F986EDA6A94B849A7A24E24B0C5FBE4421A952A6A8ACDEB2DB
            324DCEDE66404CD6C4CB2FBD241F7DF0A19454E0A024B64BD72EA9326F8C65DB
            F7DFCBCBAAA12F58B0C0B40772871B346C18F0772F9CBF20AFBFF69AF98BE114
            18A080042F72B092387D0D2ACAD66DDA04FDFB50804E9EF4854C183FDE40045F
            35CC73C9F9B57DE55600B1935933669AB501BF74E3268DE5A1871F961AB56A19
            18E36A993C79B2653F4496BE56531E7FF249F395A786A41610279673E7CFCBF7
            5BB7CAB77A4143A645193AD5AA0F3DFC903453EB93C06420F10BC467CF5F9429
            F356C89275DB220ED6F94E9E23CFF73C2AF0F370F29F3B7F492A952E2277B5AE
            6FBEEBAF16AC9283478E7B5D2671A9D269C9051FD2EB81C43F0C586ED14BEBB3
            DB305887503F3F4A37EDE52B972D8778E8FDC35225119F7AFEB973E6C8E8F746
            CA919F8E48E72E5D0CCC4A53BA6C7180AB49FE1E190067D53C9C316DBA8119D9
            0C44ED01A5602552204620DB79FDD5D7AC9882CAC427148C70F304925B09C427
            4F9C94A9AAF5E22F8643B85BF7EE76697179B1AFC8C98E3C8F3806C44EA04BFD
            F1F01159BA6CA9A511FEB0678F293AB886086806725F85440C9F5A0D2C01A573
            7A29542B5B4CFA746A2AE72E5E94CF672F957D878F7AB5EB34A904C437B2261A
            542F271D1BD7926D3F1CBA2DD3D710C00F20DEA88719DA4A80A06008667DB404
            EED691EFBD2B33A7CF305F31B48570246489CF626B79F55AD2409C3E5D7A33AB
            2943C514E4CFB833D0EEF31528206983F0D546A3B28E5E7EE4345320932B772E
            F9DD33CF48C7CE9D03FEDEAD0462848A4438753FFFEC73CBF6E0777AF6BAD73E
            7BEA575FC907A347C72AEBA22CB8DC28D5FF5CD7B858D1A2568EDEA163474917
            209B2220107F4E414714F288231107C41482F4EAD05835E28B3269EE72D9FFE3
            ED03C4F5AA9593F6B7714107B27DFB76F96CFCA7466852B8481119F1E00869D9
            BA758AF49D4BF6BDF49DE06C7DF595578CBF95AC053E1F100D2670CB3213ECC1
            674BFA1B39D17053346DDE3CA8F7880610F3D9647A1034E4D24023BEB777EF80
            67E356033117159921633E1823DF2DFCD6A8444969A33D13AD7F46E9F84FE97C
            C48038BA6234A96A895CD2FDD9BB4F1F2B40CA108095F09655D645223780B8A8
            DCDBDE03C45F7C0D101FBB7D80F836AFAC4330E5C9357DF5A59765FB8E1D663A
            51D050A95260C29A6809B4991C62D2D088B43768DC584A9628611B15AEE440E4
            E21C300077FBB66D0A2E0B6D8E706B50161D8C761F0D20A6CC99163E1F8C1A6D
            9F0F18F5EEDB472F13FF87FF56033142A41F7F3197C64E18F7BA7431DE68AC8A
            CF267C6AF381CB2206C4D1135C670031853FF7F4EC692E407F1D419018104738
            2EE49702C4080C6C1C4A00812042CFDEBD8C42B15888F9B808CD1577AA964D47
            83AC59B25AD5113DBD92FD7905BE65CB96591069F9B2A5D2B84953E9A72040D6
            011D711D9DA63FC1D746C009401A3B668C5E2C0BA566AD5AF2D4AF9EF6DB88D2
            493480F827BD4CDE7EF30DD5343F947C79F3EA337E27DD7ADC795B0231424EF1
            E42FBE30578A5C4F232DDBB4B28C058A1488F2F755108E01B1472E5C382F3FFF
            7C42CEEB05465BA550F38191C96A2DBDAB7B1C8DB84FDFBED23FA611A7FCB890
            5F121063CEAF5AB9D24A54172EF8D6C8ABEFBEE76E6BB743696CB0C4EE98BD14
            58CC983ECD825755AA54957EFDFB4BE9B2C927E8D36871EC4763E583F7475B40
            EEFE07865B3E733051E5C472F4E84F5ECD63B4F5261BF1D043D2AD7B600A485F
            20865633D40E1D8C9BEECFAFBDF28AA587C1B7F0BB3FFC41013570E6466A0131
            427E318085764CF6136DEC71AB70767816D91FC1CDFBCD1D3A08D6958F4253D7
            702425809820DB8AE52B8CEA94421898D732670EDE7577E6F469BDA4DF526B63
            82C53DF01193571CB18F3806C4FEC785FC928018410BFA76C1026B890E28030A
            943DB76EDDC65ABB640970C07171AC58BE5CBEFC62B22C5EBC48C13B93F4B8EB
            6EE9DDBBB7E42F987CDE24604099F58C19D3A55AB5EA96C34B4BF8B0E647E786
            94A1975E7CC9D8B2A87463D3570DD055F906E9CF5B964EF9FBFFFD1FABE60B56
            680F855B62CAE4C9BA27CF793A4CEBE10FA65D506A02F1F5EBD764E9E2A5F2D1
            876364CE9CD91624CD9E3D9B75338652934697C108404CB6C5F871E3A4F61DB5
            E52923FD4979BEDEA4DF29BA40CCF3962D5D66643FB4EB2A5EA298B91658231A
            E906920BE7CF5BB110EB442FBDEE3D7A1801131598012B8763401CD9B8905F1A
            1023A4902DFAEE3B993E759A2C5DBAC4B443AA821A376E2C65CA9535F6330A2D
            3264E0264F638502E71578F08F1264A3A1E7D62D5B2567CE1CD2BC654BE9A840
            48F7E7E46AED017F381E5E7BE555AB52237ADFAFFF0029AB9F15AE5062FAE6BF
            DFB074A1DC79F35871015CC5FE5285006234590A3A68814ED645FD06E42FFB29
            44A0A8E3E225ABAAC22F4D8934EF439F382E9F3AF5EB59ABF54002107F3A6EBC
            7CAEDA52EE5CB9AD0B49D32098DF0062AC8E37FEFD6FEB890685E9C0214342E6
            D93877EEBCCC51C0826B97A6B18071B90AE5ADEF5C28408C46FCD1983152BC58
            7133BD4B962A69C0175C91EC75A335C8962DAB555186FA0E373D493F70F7AEDD
            D6426AD6AC99D2540113AE1234D97081988B76D6CC190AEC73E4C0BE7D52462D
            BC264D9BD9A553A060015B6734640A583C5DBEAF58E6C9515DDB8D1B36CA74B5
            1059A32A95ABC890FB87D9251F711EB1654DCC8E0EFB5A24022891D35CD5B226
            9A28105FB8EDB226EA9335D1A8A615BF8C9FB538AA405CAD6C096959AFAA942B
            11DD5433C0044D6BE6CC99B2584199401A9D2FF2E6CB6B87A440FE02161803D8
            7069FC7CE26733DDF6EDDD67AE097C836DDBB7B392E9A2458BFA253CD9B17DBB
            691A449429B71DF1E0830AE02DFCB6530F46A64EF94A46BD375276EFD92D3DEF
            ED298F3CFAA8117A27B74F1DE90FFEE52D7A91507956D488679222FD49E3EDE2
            7CD5DC2AC7F4123AF2E311E37026611F974EBB0E1D6CCE823917A9A9113BD9A3
            EB872503B3186D97001ADC0BF7F810F1FB1380782281CAF7DFB771D5A859D358
            D4003E9757EF4FC011FCAF6889DDEFBE2BA2EE173769C40AC4CC65A4AE09F6F5
            C1830765DED7DF58393D4161EA144A942C6E2E98A2458B499EDC79243E4B66CB
            DE21187AF0C041B3CE68A2CB1EE19DEEEC7EA75969C1A68706C1BEB648E64781
            7D2D12F100F105A95EAEB8DCD7A99901F18459B7511E717A0FFB5AC726B564CB
            AEFDF2F1B4EFE48C6A6BF16136D274CF3620CE162F35CA9794360DAA4BF99281
            ABB742150076F7EE5D96DBBB7EED3A4B713B76FC985CD10D29693C9A25406C73
            AC7F26D38120460505A2BAF5EA986F389812633A488CFB649CF10943773964D8
            5035FD4A44BC9FA8D09BACC0F29D5E24D5AB579301830649A952A592BD14D05E
            70AB401749B02AAD5132E2034C5E9D23A887F60800C3B855A55A55A95DBBB6B5
            930FB68415C10A99A69F3B63FA74E3B3259A0EA56720A1120E2B64BCCE1FEBD3
            AD4777E9DEBD7B586987BC0725B9A43152D5889607A893EB1A8C6045CC548DF1
            531DCBC14307CD7222BFDB5D5A81843D7DFACC695DABEAE6D7AF5A2D70AFBFE4
            84CFA38B33FEEA6F17CC97BA75EB5901055656A4C1C343D09E6EDC242BD572D8
            B06EBD91EE53EA8E7F3D53C64C164B018871D3D12894EF5C4855F5BD5AB56AA5
            56567D4B110D767FFB0562F812662F5A272B37EF32F32C4D5C6A55B0516E7D51
            CA162BA860575B2E2848CC5DBA5E0E1F3D79A35C3A95C685A44F17A75A6B7169
            5CABA2EC3D7454662F5967B49F193344C6B58A8691357326295BBC90D4A95246
            8A154CD9B646680268493FECDE6D7F467BC424676E21BAC1774CDBF84A952B9B
            D6110AA9099A05FE3758AB387C943547A3E3015A3D63DEA4666196AC592C8044
            064872CFE6E281DE70F396CD7688312D031582702942DD98234776D58C4A1941
            384437A1CAD93367AD9806AD36737C2669D4A8B13EAF64C0DF83E7F7886AD36B
            56AD929F8EFE2455AA56B34B20DCF9E32C7319ADD34B31939ACDF4660BB681EC
            B9B3E76CEE562E5F6101D31B179EAB970DF02EFAD98056095DA3B6EDDB8795AD
            93F01EBA2EECA7157AC9B3BF589B3A75EB5820325A0A231600EBB566D51AD9B9
            73BB1C39F2936AC167F572BC62FF4E993B1722BE76E213C458C81E0A3500ED17
            882FEB26DDB9EF4739F4D3CF11B3AF45221E4ED8AB923B475603A5AB57755CFB
            8FC8D97317128038B5C6856029E4CF9D438A17CC6B008CA67E590F4F30955E7E
            9FAF2F9741173ABB6AC5900A658DCF14D1F38211FCAE1C14526F587F475D8856
            8C968136109F253EE8EC0A2717F5526703036AF1BA493347A9888439C29C64DC
            08DCBB8C2DB9BDCACFA31502C8E42D07C7FEE729A3C71A70CF0F471C08F1D98C
            8F14B2F4C18029EE11DD4F0483F8CEE7338E48CE2363C0ACE6198046B0EF6424
            48FABBCC379AFA8DD90B0E88C5148CEB7689E0968AF432268B85B1B05F994BDE
            25926EE249096B76E6F419DBBFA7F5E2275670E6D469B9A6EF8C7B08BF7176BD
            A4791FBEC2E124F60BC446B673F1B25CD20319EC3CA78438AE58787FF1BB926B
            CAB8AE1AED5EEA03311F8F9F180D18039EC3E2B9B822797A9A84CB0FA04F1B97
            FAFCCB3189494C3C8225050EE1968986F805E298C42426318949CA4B0210C724
            263189494C524FFE1F29364F5B63552B6D0000000049454E44AE426082}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 79.370130000000000000
          Width = 332.598640000000000000
          Height = 109.606370000000000000
          Fill.BackColor = cl3DLight
          Frame.Color = cl3DLight
          Frame.Typ = [ftLeft, ftRight]
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 33.236240000000000000
          Top = 88.708720000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Technician')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 200.858380000000000000
          Top = 88.708720000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Stop #')
          ParentFont = False
        end
        object WorkOrderTechnician: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 110.283550000000000000
          Top = 88.708720000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."Technician"]')
          ParentFont = False
        end
        object frxDBDataset1StopNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 247.008040000000000000
          Top = 88.708720000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."StopNumber"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 412.189240000000000000
          Top = 94.929190000000000000
          Width = 170.078850000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Fill.BackColor = cl3DLight
          Memo.UTF8W = (
            'Customer Service Contact')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 37.015770000000000000
          Top = 113.385900000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Appt. Date')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 14.338590000000000000
          Top = 138.063080000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Schedule Date')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 33.236240000000000000
          Top = 163.519790000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Install Start')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 208.417440000000000000
          Top = 113.385900000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Time')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 219.756030000000000000
          Top = 138.063080000000000000
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'By')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 219.756030000000000000
          Top = 163.519790000000000000
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'By')
          ParentFont = False
        end
        object frxDBDataset1ScheduledBy: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 247.008040000000000000
          Top = 138.063080000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."ScheduledBy"]')
          ParentFont = False
        end
        object frxDBDataset1StartBy: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 247.008040000000000000
          Top = 163.519790000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."StartBy"]')
          ParentFont = False
        end
        object frxDBDataset1AppointmentDate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 110.283550000000000000
          Top = 113.385900000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."AppointmentDate"]')
          ParentFont = False
        end
        object frxDBDataset1AppointmentTime: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 247.008040000000000000
          Top = 113.385900000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."AppointmentTime"]')
          ParentFont = False
        end
        object frxDBDataset1ScheduledDate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 110.283550000000000000
          Top = 138.063080000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."ScheduledDate"]')
          ParentFont = False
        end
        object frxDBDataset1StartDate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 110.283550000000000000
          Top = 163.519790000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."StartDate"]')
          ParentFont = False
        end
        object frxDBDataset1CSFullName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 412.189240000000000000
          Top = 110.047310000000000000
          Width = 328.819110000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Frame.Typ = []
          Memo.UTF8W = (
            '[WorkOrder."CSFullName"]')
        end
        object frxDBDataset1CSPhone: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 412.189240000000000000
          Top = 129.724490000000000000
          Width = 328.819110000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Frame.Typ = []
          Memo.UTF8W = (
            '[WorkOrder."CSPhone"]')
        end
        object frxDBDataset1CSEmail: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 412.189240000000000000
          Top = 147.842610000000000000
          Width = 328.819110000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Frame.Typ = []
          Memo.UTF8W = (
            '[WorkOrder."CSEmail"]')
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 194.756030000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job #')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 163.637910000000000000
          Top = 194.756030000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Contractor')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 451.984540000000000000
          Top = 194.756030000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job Name')
          ParentFont = False
        end
        object frxDBDataset1JobNumPart: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 62.811070000000000000
          Top = 194.756030000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."JobNumPart"]')
          ParentFont = False
        end
        object frxDBDataset1Contractor: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 236.448980000000000000
          Top = 194.756030000000000000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."Contractor"]')
          ParentFont = False
        end
        object frxDBDataset1Job_Name: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 520.457020000000000000
          Top = 194.756030000000000000
          Width = 207.874150000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."Job_Name"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 217.433210000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Street #')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 148.519790000000000000
          Top = 217.433210000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Street Name')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 482.220780000000000000
          Top = 217.433210000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City')
          ParentFont = False
        end
        object frxDBDataset1Street_Num: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 62.811070000000000000
          Top = 217.433210000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."Street_Num"]')
          ParentFont = False
        end
        object frxDBDataset1Street_Name: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 236.448980000000000000
          Top = 217.433210000000000000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."Street_Name"]')
          ParentFont = False
        end
        object frxDBDataset1Job_Location: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 520.457020000000000000
          Top = 217.433210000000000000
          Width = 207.874150000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[WorkOrder."Job_Location"]')
          ParentFont = False
        end
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 245.669450000000000000
          Width = 733.228820000000000000
          Height = 22.677180000000000000
          Fill.BackColor = cl3DLight
          Frame.Typ = []
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 10.338590000000000000
          Top = 248.448980000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'PO#')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 72.488250000000000000
          Top = 248.448980000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'PO Part')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 136.740260000000000000
          Top = 248.448980000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'PO Issued By')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 231.228510000000000000
          Top = 248.448980000000000000
          Width = 170.078730390000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vendor')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 406.071120000000000000
          Top = 248.448980000000000000
          Width = 325.039392050000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Description')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 70.031540000000000000
          Top = 246.448980000000000000
          Height = 20.787401570000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 134.283550000000000000
          Top = 246.448980000000000000
          Height = 20.787401570000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 228.551330000000000000
          Top = 246.448980000000000000
          Height = 20.787401570000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 402.748300000000000000
          Top = 246.448980000000000000
          Height = 20.787401570000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
    end
  end
  object frxWorkOrder: TfrxDBDataset
    UserName = 'WorkOrder'
    CloseDataSource = False
    DataSource = dsPrintWorkorder
    BCDToCurrency = False
    DataSetOptions = []
    Left = 473
    Top = 289
  end
  object qryPrintWorkorder: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'WO.ID'#13#10#9',T.Description AS Type'#13#10#9',WO.Technician'#13#10#9',WO.' +
      'StopNumber'#13#10#9',CONVERT(VARCHAR(10),WO.AppointmentDate,101) AS App' +
      'ointmentDate'#13#10#9',CONVERT(VARCHAR(10),CAST(WO.AppointmentDate AS T' +
      'IME), 0) AS AppointmentTime'#13#10#9',CONVERT(VARCHAR(10),WO.ScheduledD' +
      'ate,101) AS ScheduledDate'#13#10#9',WO.ScheduledBy'#13#10#9',CONVERT(VARCHAR(1' +
      '0),WO.StartDate,101) AS StartDate'#13#10#9',WO.StartBy'#13#10#9',JD.JobNum'#13#10#9',' +
      'JD.Part'#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VAR' +
      'CHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS' +
      ' JobNumPart'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Job_Name'#13#10#9',CTL.Street' +
      '_Num'#13#10#9',CTL.Street_Name'#13#10#9',JD.Job_Location'#13#10#9',WO.Description'#13#10#9',' +
      'LC.First_Name+'#39' '#39'+LC.Last_Name AS CSFullName'#13#10#9',CASE '#13#10#9#9'WHEN LC' +
      '.PrimaryPhone = '#39'Fax'#39' THEN LC.Fax'#13#10#9#9'WHEN LC.PrimaryPhone = '#39'Cel' +
      'l'#39' THEN LC.Cell'#13#10#9#9'WHEN LC.PrimaryPhone = '#39'Office'#39' AND LEN(LC.Ph' +
      'one_ext) > 0 THEN LC.Phone+'#39' ext. '#39'+LC.Phone_ext'#13#10#9#9'WHEN LC.Prim' +
      'aryPhone = '#39'Office'#39'  AND LEN(LC.Phone_ext) = 0 THEN LC.Phone'#13#10#9#9 +
      'WHEN LC.PrimaryPhone = '#39'Home'#39' THEN LC.HomePhone'#13#10#9#9'WHEN LC.Prima' +
      'ryPhone = '#39'Other'#39' THEN LC.Other_Phone'#13#10#9'END AS CSPhone'#13#10#9',LC.Ema' +
      'il AS CSEmail'#13#10'FROM ProductWorkOrders WO'#13#10#9'LEFT OUTER JOIN Produ' +
      'ctWOType T ON T.ID = WO.TypeID'#13#10#9'LEFT OUTER JOIN PCJobData JD ON' +
      ' JD.ID = WO.JobID'#13#10#9'LEFT OUTER JOIN customteamlog CTL ON CTL.job' +
      'num = WO.JobID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.Contr' +
      'actorID'#13#10#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_C' +
      'ustomerService'#13#10'WHERE WO.ID = :WOID '
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 88
      end>
    Left = 577
    Top = 289
  end
  object dsPrintWorkorder: TDataSource
    DataSet = qryPrintWorkorder
    Left = 609
    Top = 289
  end
  object qryPrintPOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'#13#10#13#10'INSERT INTO @T' +
      'ABLE'#13#10'SELECT PO_Num, MAX(SplitNumbEr) FROM _MTO_PurchaseOrders W' +
      'HERE SplitNumber > 1 GROUP BY PO_Num'#13#10#13#10'SELECT '#13#10#9'PO.WOID'#13#10#9',PO.' +
      'PO_Num'#13#10#9',ISNULL(PO.PoNumMain, PO.PO_Num) As PONumMain'#13#10#9',SplitN' +
      'umber'#13#10#9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(P' +
      'O.SplitNumber AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(' +
      '10)) END AS SplitCount'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 THEN' +
      ' '#39'Labour'#39' ELSE '#39'Material'#39' END AS POType'#13#10#9',V.CompanyName AS Vend' +
      'or'#13#10#9',PO.Amount'#13#10#9',PO.Description'#13#10#9',PO.EstimatedArrivalDate'#13#10#9',' +
      'PO.Issued_By'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'LEFT OUTER JOIN @TAB' +
      'LE T ON T.PONum = PO.PO_Num'#13#10#9'LEFT OUTER JOIN Vendor V ON V.Vend' +
      'orID = PO.VendorID '#13#10'WHERE PO.WOID = :WOID'#13#10
    Parameters = <
      item
        Name = 'WOID'
        DataType = ftInteger
        Size = -1
        Value = 88
      end>
    Left = 577
    Top = 337
  end
  object dsPrintPOs: TDataSource
    DataSet = qryPrintPOs
    Left = 609
    Top = 337
  end
  object frxPurchaseOrders: TfrxDBDataset
    UserName = 'PurchaseOrders'
    CloseDataSource = False
    FieldAliases.Strings = (
      'WOID=WOID'
      'PO_Num=PO_Num'
      'PONumMain=PONumMain'
      'SplitNumber=SplitNumber'
      'SplitCount=SplitCount'
      'POType=POType'
      'Vendor=Vendor'
      'Amount=Amount'
      'Description=Description'
      'EstimatedArrivalDate=EstimatedArrivalDate'
      'Issued_By=Issued_By')
    DataSource = dsPrintPOs
    BCDToCurrency = False
    DataSetOptions = []
    Left = 473
    Top = 329
  end
  object qryPOCount: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS POCount'#13#10'FROm _MTO_PurchaseOrders'#13#10'WHERE WOID' +
      ' = :WOID AND CancelledDate IS NULL'
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 337
    Top = 225
  end
  object pmBuildPO: TPopupMenu
    Left = 888
    Top = 459
    object AddLink1: TMenuItem
      Caption = 'Add Link'
      OnClick = AddLink1Click
    end
    object ClearLink1: TMenuItem
      Caption = 'Clear Link'
      OnClick = ClearLink1Click
    end
  end
  object qryJobDocs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 JobDocsServer1, JobDocsServer2'#13#10'FROM gasBinder.dbo.' +
      'gasBinderPrefs'
    Parameters = <>
    Left = 792
    Top = 512
  end
  object dxOpenFileDialog1: TdxOpenFileDialog
    Left = 912
    Top = 523
  end
end
