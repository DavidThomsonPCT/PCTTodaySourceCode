inherited frmJobInfo: TfrmJobInfo
  Left = 2288
  Top = 253
  Caption = 'Job Information'
  ClientHeight = 810
  ClientWidth = 951
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 969
  ExplicitHeight = 851
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 791
    Width = 951
    ExplicitTop = 791
    ExplicitWidth = 951
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 951
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = frmDeliveryForecast.Images
    TabOrder = 1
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
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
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
  object pnlJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 951
    Height = 142
    Align = alTop
    Buttons = []
    Caption = 'Job Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label2: TLabel
      Left = 522
      Top = 28
      Width = 28
      Height = 13
      Caption = 'Order'
    end
    object Label15: TLabel
      Left = 495
      Top = 55
      Width = 55
      Height = 13
      Caption = 'Shop Hours'
    end
    object Label9: TLabel
      Left = 500
      Top = 79
      Width = 50
      Height = 26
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
      DataBinding.DataSource = dsShopHours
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
      Left = 243
      Top = 24
      Caption = 'Part'
    end
    object lblContractor: TcxLabel
      Left = 95
      Top = 51
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 157
      Top = 50
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsShopHours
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
      Left = 100
      Top = 78
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 157
      Top = 77
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsShopHours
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
      DataBinding.DataSource = dsShopHours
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
      Top = 25
      DataBinding.DataField = 'Orders'
      DataBinding.DataSource = dsShopHours
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edOrderPropertiesEditValueChanged
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 75
    end
    object lblJobLocation: TcxLabel
      Left = 84
      Top = 104
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 157
      Top = 103
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsShopHours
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
      Top = 79
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsShopHours
      Properties.OnEditValueChanged = edOrderPropertiesEditValueChanged
      TabOrder = 12
      Height = 45
      Width = 255
    end
    object cxLabel3: TcxLabel
      Left = 674
      Top = 25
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
      AnchorX = 725
      AnchorY = 35
    end
    object edEngStart: TcxDBDateEdit
      Left = 731
      Top = 25
      DataBinding.DataField = 'Eng_Start'
      DataBinding.DataSource = dsShopHours
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 80
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 731
      Top = 50
      DataBinding.DataField = 'Committed_Delivery_Original'
      DataBinding.DataSource = dsShopHours
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 80
    end
    object lblOriginalCommit: TcxLabel
      Left = 628
      Top = 44
      AutoSize = False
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
      Properties.WordWrap = True
      Height = 35
      Width = 97
      AnchorX = 725
      AnchorY = 62
    end
    object edtShopHours: TcxDBCurrencyEdit
      Left = 556
      Top = 52
      DataBinding.DataField = 'HoursPerJob'
      DataBinding.DataSource = dsShopHours
      Properties.DecimalPlaces = 5
      Properties.DisplayFormat = ',0.00000;(,0.00000)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 75
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [3]
    Left = 0
    Top = 408
    Width = 951
    Height = 383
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
    object cxGrid3: TcxGrid
      Left = 1
      Top = 82
      Width = 943
      Height = 294
      Align = alClient
      TabOrder = 0
      object gvMasterChangeLog: TcxGridDBTableView
        OnKeyDown = gvMasterChangeLogKeyDown
        OnMouseDown = gvMasterChangeLogMouseDown
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = gvMasterChangeLogCanFocusRecord
        OnEditing = gvMasterChangeLogEditing
        OnEditKeyDown = gvMasterChangeLogEditKeyDown
        DataController.DataSource = dsMasterHistory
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
        OnColumnHeaderClick = gvMasterChangeLogColumnHeaderClick
        object gvMasterChangeLogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvMasterChangeLogJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvMasterChangeLogLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDataText = gvMasterChangeLogLogInDateGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvMasterChangeLogLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDataText = gvMasterChangeLogLoggedInByGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvMasterChangeLogDeliveryStatus: TcxGridDBColumn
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
        object gvMasterChangeLogContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvMasterChangeLogSiteReady: TcxGridDBColumn
          Caption = 'Site Ready'
          DataBinding.FieldName = 'SiteReady'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogSiteReadyPropertiesValidate
          OnGetDataText = gvMasterChangeLogSiteReadyGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvMasterChangeLogMfgStart: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'MfgStart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogMfgStartPropertiesValidate
          OnGetDataText = gvMasterChangeLogMfgStartGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvMasterChangeLogCommittedDelivery: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'CommittedDelivery'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogCommittedDeliveryPropertiesValidate
          OnGetDataText = gvMasterChangeLogCommittedDeliveryGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvMasterChangeLogPlannedInstall: TcxGridDBColumn
          Caption = 'Planned Install'
          DataBinding.FieldName = 'PlannedInstall'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogPlannedInstallPropertiesValidate
          OnGetDataText = gvMasterChangeLogPlannedInstallGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvMasterChangeLogComment: TcxGridDBColumn
          Caption = 'Date Change Comments'
          DataBinding.FieldName = 'Comment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 223
        end
        object gvMasterChangeLogCommit7: TcxGridDBColumn
          DataBinding.FieldName = 'Commit7New'
          DataBinding.IsNullValueType = True
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object gvMasterChangeLogSite7: TcxGridDBColumn
          DataBinding.FieldName = 'Site7New'
          DataBinding.IsNullValueType = True
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object gvMasterChangeLogNextFollowUp: TcxGridDBColumn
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
      object cxGridLevel2: TcxGridLevel
        GridView = gvMasterChangeLog
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 24
      Width = 943
      Height = 58
      Align = alTop
      TabOrder = 1
      DesignSize = (
        943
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
        Left = 504
        Top = 2
        Width = 185
        Height = 51
        Anchors = [akTop, akRight]
        Caption = 'Calculate'
        TabOrder = 1
        object cbCalc: TcxCheckBox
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
  object pnlMiddleBit: TPanel [4]
    Left = 0
    Top = 181
    Width = 951
    Height = 227
    Align = alTop
    TabOrder = 4
    object pnlScheduling: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 750
      Height = 225
      Align = alClient
      Buttons = []
      Caption = 'Scheduling Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      TabOrder = 0
      object Label3: TLabel
        Left = 3
        Top = 103
        Width = 71
        Height = 13
        Hint = 'Job site contact.'
        Caption = 'Job Supervisor'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsUnderline]
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
      end
      object Label1: TLabel
        Left = 22
        Top = 82
        Width = 52
        Height = 13
        Hint = 'Contractor contact.'
        Caption = 'Contractor'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsUnderline]
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
      end
      object lblPlannedInstallDate: TcxLabel
        Left = 544
        Top = 23
        Caption = 'Planned Install'
        Style.TextColor = clDefault
        Transparent = True
      end
      object edPlannedInstallDate: TcxDBDateEdit
        Left = 624
        Top = 22
        DataBinding.DataField = 'planned_install_date'
        DataBinding.DataSource = frmDeliveryForecast.dsDelivery
        Enabled = False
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
        Left = 237
        Top = 23
        Caption = 'Committed Delivery'
        Style.TextColor = clDefault
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Transparent = True
        Width = 97
        AnchorX = 334
      end
      object lblComments: TcxLabel
        Left = 10
        Top = 127
        Caption = 'Comments'
        Style.TextColor = clDefault
        Transparent = True
      end
      object memoComments: TcxDBMemo
        Left = 13
        Top = 145
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = frmDeliveryForecast.dsDelivery
        Enabled = False
        TabOrder = 5
        Height = 60
        Width = 199
      end
      object memoDelivery: TcxDBMemo
        Left = 223
        Top = 145
        DataBinding.DataField = 'delivery_comments'
        DataBinding.DataSource = frmDeliveryForecast.dsDelivery
        Enabled = False
        TabOrder = 6
        Height = 60
        Width = 210
      end
      object lblDeliveryComments: TcxLabel
        Left = 225
        Top = 127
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
        DataBinding.DataSource = frmDeliveryForecast.dsDelivery
        Enabled = False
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
        Top = 49
        DataBinding.DataField = 'Shipped'
        DataBinding.DataSource = frmDeliveryForecast.dsDelivery
        Enabled = False
        TabOrder = 11
        Width = 100
      end
      object edSiteReady: TcxDBDateEdit
        Left = 80
        Top = 22
        DataBinding.DataField = 'Site_Ready_Date'
        DataBinding.DataSource = frmDeliveryForecast.dsDelivery
        Enabled = False
        TabOrder = 12
        Width = 100
      end
      object edCommittedDelivery: TcxDBDateEdit
        Left = 340
        Top = 22
        DataBinding.DataField = 'Committed_Delivery_Date'
        DataBinding.DataSource = frmDeliveryForecast.dsDelivery
        Enabled = False
        TabOrder = 13
        Width = 100
      end
      object cxGrid2: TcxGrid
        Left = 80
        Top = 103
        Width = 644
        Height = 19
        TabOrder = 14
        object gvJobSuper: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dmcontacts.dsJobSuper
          DataController.KeyFieldNames = 'ID'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsData.Appending = True
          OptionsData.Deleting = False
          OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
          OptionsView.ScrollBars = ssNone
          OptionsView.GroupByBox = False
          OptionsView.Header = False
          Preview.AutoHeight = False
          Styles.Background = dmcontacts.cxStyle1
          Styles.Content = dmcontacts.cxStyle1
          Styles.ContentEven = dmcontacts.cxStyle1
          Styles.ContentOdd = dmcontacts.cxStyle1
          Styles.Inactive = dmcontacts.cxStyle1
          object cxGridDBColumn1: TcxGridDBColumn
            DataBinding.FieldName = 'First_Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object cxGridDBColumn2: TcxGridDBColumn
            DataBinding.FieldName = 'Last_Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object cxGridDBColumn5: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            Width = 80
          end
          object cxGridDBColumn6: TcxGridDBColumn
            DataBinding.FieldName = 'Phone'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            Width = 100
          end
          object cxGridDBColumn7: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            Width = 100
          end
          object cxGridDBColumn8: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.ReadOnly = False
            Properties.SingleClick = True
            Properties.UsePrefix = upOnlyOnExecute
            Properties.Prefix = 'mailto:'
            Width = 200
          end
        end
        object cxGridLevel3: TcxGridLevel
          GridView = gvJobSuper
        end
      end
      object cxGrid4: TcxGrid
        Left = 80
        Top = 82
        Width = 644
        Height = 19
        TabOrder = 15
        object gvContractor: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dmcontacts.dsContractor
          DataController.KeyFieldNames = 'ID'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsData.Appending = True
          OptionsData.Deleting = False
          OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
          OptionsView.ScrollBars = ssNone
          OptionsView.GroupByBox = False
          OptionsView.Header = False
          Preview.AutoHeight = False
          Styles.Background = dmcontacts.cxStyle1
          Styles.Content = dmcontacts.cxStyle1
          Styles.ContentEven = dmcontacts.cxStyle1
          Styles.ContentOdd = dmcontacts.cxStyle1
          Styles.Inactive = dmcontacts.cxStyle1
          object cxGridDBColumn3: TcxGridDBColumn
            DataBinding.FieldName = 'First_Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object cxGridDBColumn4: TcxGridDBColumn
            DataBinding.FieldName = 'Last_Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object cxGridDBColumn9: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            Width = 80
          end
          object cxGridDBColumn10: TcxGridDBColumn
            DataBinding.FieldName = 'Phone'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            Width = 100
          end
          object cxGridDBColumn11: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            Width = 100
          end
          object cxGridDBColumn12: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.ReadOnly = False
            Properties.SingleClick = True
            Properties.UsePrefix = upOnlyOnExecute
            Properties.Prefix = 'mailto:'
            Width = 200
          end
        end
        object cxGridLevel4: TcxGridLevel
          GridView = gvContractor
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
        Left = 624
        Top = 49
        DataBinding.DataField = 'Committed_CabInstall'
        DataBinding.DataSource = frmDeliveryForecast.dsDelivery
        Enabled = False
        TabOrder = 17
        Width = 100
      end
      object rgPreSched: TcxDBRadioGroup
        Left = 443
        Top = 128
        Caption = '          Pre-Scheduling Notes'
        DataBinding.DataField = 'PreSched_High'
        DataBinding.DataSource = frmDeliveryForecast.dsDelivery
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
        TabOrder = 18
        Height = 80
        Width = 281
      end
      object memPreSched: TcxDBMemo
        Left = 503
        Top = 144
        DataBinding.DataField = 'PreSched_Notes'
        DataBinding.DataSource = frmDeliveryForecast.dsDelivery
        TabOrder = 19
        Height = 60
        Width = 215
      end
    end
    object pnlServices: TJvCaptionPanel
      Left = 751
      Top = 1
      Width = 199
      Height = 225
      Align = alRight
      Buttons = []
      Caption = 'Services'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      TabOrder = 1
      object cbInstallFinishedFloor: TcxDBCheckBox
        Left = 15
        Top = 24
        Caption = 'Final Touch-Up && Adjustment'
        DataBinding.DataField = 'FinalTouchUp'
        DataBinding.DataSource = dsInstallServices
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
        Left = 21
        Top = 46
        Caption = 'Knobs && Pulls (Drill && Install)'
        DataBinding.DataField = 'KnobsPulls'
        DataBinding.DataSource = dsInstallServices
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
        Left = 68
        Top = 69
        Caption = 'Return Install Trip'
        DataBinding.DataField = 'ReturnTrip'
        DataBinding.DataSource = dsInstallServices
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
        Left = 7
        Top = 92
        Caption = 'Integrated App Panel Measure'
        DataBinding.DataField = 'AppliancePanelMeasure'
        DataBinding.DataSource = dsInstallServices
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
        Left = 10
        Top = 115
        Caption = 'App Panels Installed (On-Site)'
        DataBinding.DataField = 'AppliancePanelInstall'
        DataBinding.DataSource = dsInstallServices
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
        Left = 27
        Top = 138
        Caption = 'Install on Finished Flooring'
        DataBinding.DataField = 'InstallFinishedFloor'
        DataBinding.DataSource = dsInstallServices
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
        Left = 34
        Top = 161
        Caption = 'Trash Pick-Up Requested'
        DataBinding.DataField = 'TrashPickUpRequest'
        DataBinding.DataSource = dsInstallServices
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
        Left = 79
        Top = 184
        Caption = 'Farmhouse Sink'
        DataBinding.DataField = 'FarmSink'
        DataBinding.DataSource = dsInstallServices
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
  inherited mnuSystem: TJvSystemPopup
    Left = 718
    Top = 20
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 750
    Top = 20
  end
  inherited tmrCheckUpdate: TTimer
    Left = 686
    Top = 20
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 322
    Top = 65534
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid3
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
      ReportDocument.CreationDate = 45373.621255717590000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryMasterHistory: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT    * '
      'FROM ChangeLog_Master'
      'ORDER BY LogInDate')
    Left = 248
    Top = 546
  end
  object dsMasterHistory: TDataSource
    DataSet = qryMasterHistory
    Left = 248
    Top = 610
  end
  object dsShopHours: TDataSource
    DataSet = qryShopHours
    Left = 359
    Top = 604
  end
  object qryShopHours: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT    *'
      'FROM PCJobData'
      'WHERE ID = 343825')
    Left = 360
    Top = 540
  end
  object ADOCommand1: TADOCommand
    Connection = dmDeliveryForecast.dbMPCS
    Parameters = <>
    ParamCheck = False
    Left = 210
    Top = 65535
  end
  object dsSearch: TDataSource
    DataSet = qrySearch
    Left = 518
    Top = 604
  end
  object qrySearch: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    ParamCheck = False
    Parameters = <>
    Left = 518
    Top = 546
  end
  object dsSearch2: TDataSource
    DataSet = qrySearch2
    Left = 434
    Top = 608
  end
  object qrySearch2: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    ParamCheck = False
    Parameters = <>
    Left = 434
    Top = 550
  end
  object qryJobSuper: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    ParamCheck = False
    Parameters = <>
    Left = 142
    Top = 546
  end
  object dsJobSuper: TDataSource
    DataSet = qryJobSuper
    Left = 142
    Top = 604
  end
  object dsContractor: TDataSource
    DataSet = qryContractor
    Left = 42
    Top = 600
  end
  object qryContractor: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    ParamCheck = False
    Parameters = <>
    Left = 42
    Top = 550
  end
  object dsInstallServices: TDataSource
    DataSet = qryInstallServices
    Left = 634
    Top = 606
  end
  object qryInstallServices: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'jobid'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    SQL.Strings = (
      'SELECT *'
      'FROM JobServices'
      'WHERE JobID = :jobid')
    Left = 636
    Top = 550
  end
end
