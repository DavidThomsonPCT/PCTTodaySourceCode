object frmJobInfoNew: TfrmJobInfoNew
  Left = 2288
  Top = 253
  Caption = 'Job Information'
  ClientHeight = 810
  ClientWidth = 1023
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1023
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = frmDeliveryForecast.Images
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
      Left = 47
      Top = 0
      Action = acCancel
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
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
    object ToolButton2: TToolButton
      Left = 133
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 1023
    Height = 142
    Align = alTop
    Buttons = []
    Caption = 'Job Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label2: TLabel
      Left = 520
      Top = 28
      Width = 30
      Height = 15
      Caption = 'Order'
    end
    object Label15: TLabel
      Left = 488
      Top = 55
      Width = 62
      Height = 15
      Caption = 'Shop Hours'
    end
    object Label9: TLabel
      Left = 491
      Top = 79
      Width = 59
      Height = 30
      Alignment = taRightJustify
      Caption = 'Delivery Comments'
      WordWrap = True
    end
    object lblJobnum: TcxLabel
      Left = 119
      Top = 24
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 157
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 65
    end
    object lblPart: TcxLabel
      Left = 242
      Top = 24
      Caption = 'Part'
    end
    object lblContractor: TcxLabel
      Left = 90
      Top = 53
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 157
      Top = 52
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 162
    end
    object lblJobName: TcxLabel
      Left = 94
      Top = 82
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 157
      Top = 81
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 162
    end
    object edPart: TcxDBTextEdit
      Left = 273
      Top = 23
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 46
    end
    object edOrder: TcxDBTextEdit
      Left = 556
      Top = 23
      DataBinding.DataField = 'Orders'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 75
    end
    object lblJobLocation: TcxLabel
      Left = 77
      Top = 111
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 157
      Top = 110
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 162
    end
    object memDeliveryComments: TcxDBMemo
      Left = 556
      Top = 81
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsJobInfo
      TabOrder = 12
      Height = 52
      Width = 326
    end
    object cxLabel3: TcxLabel
      Left = 745
      Top = 24
      AutoSize = False
      Caption = 'Eng Start'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Height = 19
      Width = 51
      AnchorX = 796
      AnchorY = 34
    end
    object edEngStart: TcxDBDateEdit
      Left = 802
      Top = 23
      DataBinding.DataField = 'Eng_Start'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 80
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 802
      Top = 52
      DataBinding.DataField = 'Committed_Delivery_Original'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 80
    end
    object lblOriginalCommit: TcxLabel
      Left = 660
      Top = 54
      Caption = 'Original Committed Delivery'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      AnchorX = 796
      AnchorY = 63
    end
    object edtShopHours: TcxDBCurrencyEdit
      Left = 556
      Top = 52
      DataBinding.DataField = 'HoursPerJob'
      DataBinding.DataSource = dsJobInfo
      Properties.DecimalPlaces = 5
      Properties.DisplayFormat = ',0.00000;(,0.00000)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 75
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 441
    Width = 1023
    Height = 369
    Align = alClient
    Buttons = []
    Caption = 'Date Change Information:'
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
    object grdChangeLog: TcxGrid
      Left = 1
      Top = 82
      Width = 1015
      Height = 280
      Align = alClient
      TabOrder = 0
      object tvChangeLog: TcxGridDBTableView
        OnKeyDown = tvChangeLogKeyDown
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvChangeLogCanFocusRecord
        OnEditing = tvChangeLogEditing
        OnEditKeyDown = tvChangeLogEditKeyDown
        DataController.DataSource = dsChangeLog
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        DateTimeHandling.Grouping = dtgByDate
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OnColumnHeaderClick = tvChangeLogColumnHeaderClick
        object tvChangeLogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvChangeLogJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvChangeLogLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvChangeLogLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvChangeLogDeliveryStatus: TcxGridDBColumn
          Caption = 'Delivery Status'
          DataBinding.FieldName = 'DeliveryStatus'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Best Guess'
            'Confirmed'
            'Re-scheduled'
            'Re-scheduled Confirmed')
          HeaderAlignmentHorz = taCenter
          Width = 117
        end
        object tvChangeLogContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvChangeLogServices: TcxGridDBColumn
          DataBinding.FieldName = 'Services'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Delivery/Install'
            'Delivery Only'
            'Will Call')
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvChangeLogSiteReady: TcxGridDBColumn
          Caption = 'Site Ready'
          DataBinding.FieldName = 'SiteReady'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogSiteReadyPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvChangeLogMfgStart: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'MfgStart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogMfgStartPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvChangeLogCommittedDelivery: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'CommittedDelivery'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogCommittedDeliveryPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvChangeLogPlannedInstall: TcxGridDBColumn
          Caption = 'Planned Install'
          DataBinding.FieldName = 'PlannedInstall'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogPlannedInstallPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvChangeLogComment: TcxGridDBColumn
          Caption = 'Date Change Comments'
          DataBinding.FieldName = 'Comment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 223
        end
        object tvChangeLogCommit7: TcxGridDBColumn
          DataBinding.FieldName = 'Commit7New'
          DataBinding.IsNullValueType = True
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object tvChangeLogSite7: TcxGridDBColumn
          DataBinding.FieldName = 'Site7New'
          DataBinding.IsNullValueType = True
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object tvChangeLogNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up Date'
          DataBinding.FieldName = 'NextFollowUp'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
      end
      object lvChangeLog: TcxGridLevel
        GridView = tvChangeLog
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 24
      Width = 1015
      Height = 58
      Align = alTop
      TabOrder = 1
      DesignSize = (
        1015
        58)
      object gbCommentType: TcxRadioGroup
        Left = 4
        Top = 2
        Caption = 'Comment Type'
        ParentBackground = False
        ParentColor = False
        Properties.Columns = 5
        Properties.Items = <
          item
            Caption = 'Placeholder'
          end
          item
            Caption = 'Finalized'
          end
          item
            Caption = 'Moved Up'
          end
          item
            Caption = 'Moved Out'
          end
          item
            Caption = 'Custom'
          end>
        Style.Color = clBtnFace
        TabOrder = 0
        Height = 51
        Width = 502
      end
      object GroupBox1: TGroupBox
        Left = 576
        Top = 2
        Width = 185
        Height = 51
        Anchors = [akTop, akRight]
        Caption = 'Calculate'
        TabOrder = 1
        object cbSiteReadyCalc: TcxCheckBox
          Left = 14
          Top = 19
          Caption = ' from Site Ready'
          ParentBackground = False
          ParentColor = False
          Properties.Alignment = taLeftJustify
          Style.Color = clBtnFace
          TabOrder = 0
        end
      end
    end
  end
  object pnlMiddleBit: TPanel
    Left = 0
    Top = 181
    Width = 1023
    Height = 260
    Align = alTop
    TabOrder = 2
    object pnlScheduling: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 798
      Height = 258
      Align = alClient
      Buttons = []
      Caption = 'Scheduling Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object lblPlannedInstallDate: TcxLabel
        Left = 544
        Top = 23
        Caption = 'Planned Install'
        Style.TextColor = clDefault
        Transparent = True
      end
      object edPlannedInstallDate: TcxDBDateEdit
        Left = 642
        Top = 21
        DataBinding.DataField = 'planned_install_date'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 100
      end
      object lblSiteReadyDate: TcxLabel
        Left = 18
        Top = 23
        Caption = 'Site Ready'
        Style.TextColor = clDefault
        Transparent = True
      end
      object lblCommittedDeliveryDate: TcxLabel
        Left = 224
        Top = 22
        Caption = 'Committed Delivery'
        Style.TextColor = clDefault
        Properties.Alignment.Horz = taRightJustify
        Transparent = True
        AnchorX = 334
      end
      object lblComments: TcxLabel
        Left = 2
        Top = 161
        Caption = 'Comments'
        Style.TextColor = clDefault
        Transparent = True
      end
      object memoComments: TcxDBMemo
        Left = 5
        Top = 179
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Height = 60
        Width = 199
      end
      object memoDelivery: TcxDBMemo
        Left = 215
        Top = 179
        DataBinding.DataField = 'delivery_comments'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Height = 60
        Width = 210
      end
      object lblDeliveryComments: TcxLabel
        Left = 217
        Top = 161
        Caption = 'Delivery Comments'
        Style.TextColor = clDefault
        Transparent = True
      end
      object lblDriver: TcxLabel
        Left = 41
        Top = 50
        Caption = 'Driver'
        Style.TextColor = clDefault
        Transparent = True
      end
      object edDriver: TcxDBTextEdit
        Left = 80
        Top = 49
        DataBinding.DataField = 'Driver'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 100
      end
      object lblShipped: TcxLabel
        Left = 265
        Top = 50
        Caption = 'Delivery Date'
        Style.TextColor = clDefault
        Transparent = True
      end
      object edShipped: TcxDBDateEdit
        Left = 340
        Top = 51
        DataBinding.DataField = 'Shipped'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 100
      end
      object edSiteReady: TcxDBDateEdit
        Left = 80
        Top = 22
        DataBinding.DataField = 'Site_Ready_Date'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 100
      end
      object edCommittedDelivery: TcxDBDateEdit
        Left = 340
        Top = 22
        DataBinding.DataField = 'Committed_Delivery_Date'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 100
      end
      object grdRoles: TcxGrid
        Left = 7
        Top = 86
        Width = 735
        Height = 64
        TabOrder = 14
        object tvRoles: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvRolesEditing
          DataController.DataSource = dsRoles
          DataController.KeyFieldNames = 'ID'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsData.Appending = True
          OptionsData.Deleting = False
          OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
          OptionsView.GroupByBox = False
          Preview.AutoHeight = False
          Styles.ContentOdd = dmDeliveryForecast.sytOdd
          Styles.Inactive = dmcontacts.cxStyle1
          object tvRolesRole: TcxGridDBColumn
            Caption = 'Role'
            DataBinding.FieldName = 'Contact'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object cxGridDBFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object cxGridDBLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object cxGridDBTitle: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object cxGridDBPhone: TcxGridDBColumn
            DataBinding.FieldName = 'Phone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object cxGridDBCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object cxGridDBEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.ReadOnly = False
            Properties.SingleClick = True
            Properties.UsePrefix = upOnlyOnExecute
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 222
          end
        end
        object lvRoles: TcxGridLevel
          GridView = tvRoles
        end
      end
      object cxLabel1: TcxLabel
        Left = 483
        Top = 50
        Caption = 'Committed Install Complete'
        Style.TextColor = clDefault
        Transparent = True
      end
      object edCommittedINstall: TcxDBDateEdit
        Left = 642
        Top = 49
        DataBinding.DataField = 'Committed_CabInstall'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 16
        Width = 100
      end
      object rgPreSched: TcxDBRadioGroup
        Left = 435
        Top = 156
        DataBinding.DataField = 'PreSched_High'
        DataBinding.DataSource = dsJobInfo
        Properties.Items = <
          item
            Caption = 'Green'
          end
          item
            Caption = 'Red'
          end
          item
            Caption = 'Clear'
          end>
        Style.Edges = []
        TabOrder = 17
        Height = 86
        Width = 62
      end
      object memPreSched: TcxDBMemo
        Left = 503
        Top = 186
        DataBinding.DataField = 'PreSched_Notes'
        DataBinding.DataSource = dsJobInfo
        TabOrder = 18
        Height = 55
        Width = 244
      end
      object cxLabel2: TcxLabel
        Left = 452
        Top = 161
        Caption = 'Pre-Schedule Notes'
        Style.TextColor = clDefault
        Transparent = True
      end
    end
    object pnlServices: TJvCaptionPanel
      Left = 799
      Top = 1
      Width = 223
      Height = 258
      Align = alRight
      Buttons = []
      Caption = 'Services'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object cbInstallFinishedFloor: TcxDBCheckBox
        Left = 15
        Top = 24
        Caption = 'Final Touch-Up && Adjustment'
        DataBinding.DataField = 'FinalTouchUp'
        DataBinding.DataSource = dsJobServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 0
      end
      object cbTrashPickup: TcxDBCheckBox
        Left = 20
        Top = 51
        Caption = 'Knobs && Pulls (Drill && Install)'
        DataBinding.DataField = 'KnobsPulls'
        DataBinding.DataSource = dsJobServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 1
      end
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 82
        Top = 78
        Caption = 'Return Install Trip'
        DataBinding.DataField = 'ReturnTrip'
        DataBinding.DataSource = dsJobServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 2
      end
      object cxDBCheckBox2: TcxDBCheckBox
        Left = 14
        Top = 106
        Caption = 'Integrated App Panel Measure'
        DataBinding.DataField = 'AppliancePanelMeasure'
        DataBinding.DataSource = dsJobServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 3
      end
      object cxDBCheckBox3: TcxDBCheckBox
        Left = 16
        Top = 133
        Caption = 'App Panels Installed (On-Site)'
        DataBinding.DataField = 'AppliancePanelInstall'
        DataBinding.DataSource = dsJobServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 4
      end
      object cxDBCheckBox4: TcxDBCheckBox
        Left = 31
        Top = 161
        Caption = 'Install on Finished Flooring'
        DataBinding.DataField = 'InstallFinishedFloor'
        DataBinding.DataSource = dsJobServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 5
      end
      object cxDBCheckBox5: TcxDBCheckBox
        Left = 43
        Top = 188
        Caption = 'Trash Pick-Up Requested'
        DataBinding.DataField = 'TrashPickUpRequest'
        DataBinding.DataSource = dsJobServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 6
      end
      object cxDBCheckBox6: TcxDBCheckBox
        Left = 89
        Top = 216
        Caption = 'Farmhouse Sink'
        DataBinding.DataField = 'FarmSink'
        DataBinding.DataSource = dsJobServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 7
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 322
    Top = 65534
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdChangeLog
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
      ReportDocument.CreationDate = 45393.626812037040000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object ADOCommand1: TADOCommand
    Connection = dmDeliveryForecast.dbMPCS
    Parameters = <>
    ParamCheck = False
    Left = 210
    Top = 65535
  end
  object ActionList1: TActionList
    Images = frmDeliveryForecast.Images
    OnUpdate = ActionList1Update
    Left = 448
    Top = 8
    object acSave: TAction
      Caption = 'Save Changes'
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
  object datJobInfo: TADODataSet
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT TOP 10 '#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name AS Cont' +
      'ractor'#13#10#9',JD.ContractorID'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',J' +
      'D.Orders'#13#10#9',JD.HoursPerJob'#13#10#9',JD.Eng_Start'#13#10#9',JD.Committed_Deliv' +
      'ery_Original'#13#10#9',JD.Comments'#13#10#9',JD.Site_Ready_Date'#13#10#9',JD.Mfg_Star' +
      't'#13#10#9',JD.Driver'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Committed_Del' +
      'ivery_Qualifier'#13#10#9',JD.Shipped'#13#10#9',JD.Planned_Install_Date'#13#10#9',JD.C' +
      'ommitted_CabInstall'#13#10#9',JD.Delivery_Comments'#13#10#9',JD.PreSched_Notes' +
      #13#10#9',JD.PreSched_High'#13#10#9',JD.Services'#13#10'FROM PCJobData JD'#13#10#9'LEFT OU' +
      'TER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10'WHERE JD.ID = :' +
      'JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4119880000c
      end>
    Left = 368
    Top = 71
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 368
    Top = 119
  end
  object datJobServices: TADODataSet
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM JobServices '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 411988
      end>
    Left = 400
    Top = 71
  end
  object dsJobServices: TDataSource
    DataSet = datJobServices
    Left = 400
    Top = 120
  end
  object qryRoles: TADODataSet
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'SELECT JD.ID'#13#10#9','#39'Contractor'#39' AS Con' +
      'tact'#13#10#9',JD.Role_Contractor'#13#10#9',LCC.First_Name'#13#10#9',LCC.Last_Name'#13#10#9 +
      ',LCC.Title'#13#10#9',LCC.Phone'#13#10#9',LCC.Cell'#13#10#9',LCC.Email'#13#10'FROM PCJobData' +
      ' JD'#13#10#9'LEFT OUTER JOIN Leads_Contacts LCC ON LCC.ID = JD.Role_Con' +
      'tractor'#13#10'WHERE JD.ID = @JOBID'#13#10'UNION ALL'#13#10'SELECT JD.ID'#13#10#9','#39'Job S' +
      'upervisor'#39' AS Contact'#13#10#9',JD.Role_JobSuper'#13#10#9',LCC.First_Name'#13#10#9',L' +
      'CC.Last_Name'#13#10#9',LCC.Title'#13#10#9',LCC.Phone'#13#10#9',LCC.Cell'#13#10#9',LCC.Email'#13 +
      #10'FROM PCJobData JD'#13#10#9'LEFT OUTER JOIN Leads_Contacts LCC ON LCC.I' +
      'D = JD.Role_JobSuper'#13#10'WHERE JD.ID = @JOBID'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Value = 412006
      end>
    Left = 432
    Top = 71
  end
  object dsRoles: TDataSource
    DataSet = qryRoles
    Left = 432
    Top = 111
  end
  object datChangeLog: TADODataSet
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    BeforePost = datChangeLogBeforePost
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM ChangeLog_Master'#13#10'WHERE JobID = :JobID'#13#10'ORDER BY' +
      ' ID DESC'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 30
        Value = Null
      end>
    Left = 233
    Top = 622
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 233
    Top = 678
  end
  object cmdUpdDaysStartCommit: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @STARTDATE DATETIME = :MfgS' +
      'tart '#13#10'DECLARE @DELIVERY DATETIME = :CommittedDeliveryDate'#13#10#13#10'DE' +
      'CLARE @COUNT INT'#13#10'SELECT @COUNT + COUNT(ID)'#13#10'FROM Calendar '#13#10'WHE' +
      'RE CalendarDays >= @STARTDATE '#13#10#9'AND CalendarDays < @DELIVERY AN' +
      'D OfficeWorkdays LIKE '#39'Workday'#39#13#10#13#10'UPDATE PCJobData '#13#10#9'SET pd_Da' +
      'ysStartCommit = @COUNT'#13#10'WHERE ID = @JOBID'#13#10
    Connection = dmDeliveryForecast.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'MfgStart'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'CommittedDeliveryDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 329
    Top = 657
  end
  object qryLastChangeLog: TADODataSet
    Connection = dmDeliveryForecast.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1'#13#10#9'JobID'#13#10#9',CASE '#13#10#9#9'WHEN ([Services] = '#39'Delivery On' +
      'ly'#39') OR ([Services] = '#39'Will Call'#39') THEN NULL'#13#10#9' ELSE [Services]'#13 +
      #10#9' END AS [Services]'#13#10#9',SiteReady'#13#10#9',MfgStart'#13#10#9',CASE '#13#10#9#9'WHEN (' +
      '[Services] = '#39'Will Call'#39') THEN NULL'#13#10#9' ELSE CommittedDelivery'#13#10#9 +
      ' END AS CommittedDelivery'#13#10#9',CASE '#13#10#9#9'WHEN ([Services] = '#39'Delive' +
      'ry Only'#39') OR ([Services] = '#39'Will Call'#39') THEN NULL'#13#10#9' ELSE Planne' +
      'dInstall'#13#10#9' END AS PlannedInstall'#13#10'FROM ChangeLog_Master '#13#10'WHERE' +
      ' JobID = :JobID'#13#10'ORDER BY ID DESC'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 30
        Value = Null
      end>
    Left = 129
    Top = 634
  end
  object qryDates: TADODataSet
    LockType = ltReadOnly
    Parameters = <>
    Left = 512
    Top = 649
  end
end
