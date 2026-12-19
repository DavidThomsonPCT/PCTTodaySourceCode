inherited frmDeliveryForecastForm: TfrmDeliveryForecastForm
  Left = 785
  Top = 433
  Caption = 'Delivery Schedule Form'
  ClientHeight = 359
  ClientWidth = 799
  Position = poMainFormCenter
  OnCanResize = FormCanResize
  ExplicitWidth = 813
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 334
    Width = 799
    Height = 25
    ExplicitTop = 333
    ExplicitWidth = 799
    ExplicitHeight = 25
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 799
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 40
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = frmDeliveryForecast.Images
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 13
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
      Left = 48
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton2: TToolButton
      Left = 88
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 13
      Style = tbsSeparator
    end
  end
  object pnlJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 799
    Height = 80
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 803
    object lblFinalDate: TLabel
      Left = 593
      Top = 27
      Width = 67
      Height = 13
      Caption = 'Finalized Date'
    end
    object lblFinalAmount: TLabel
      Left = 579
      Top = 49
      Width = 81
      Height = 13
      Caption = 'Finalized Amount'
    end
    object lblJobnum: TcxLabel
      Left = 27
      Top = 23
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 65
      Top = 22
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 0
      Width = 70
    end
    object lblPart: TcxLabel
      Left = 142
      Top = 23
      Caption = 'Part'
    end
    object lblSalesRep: TcxLabel
      Left = 223
      Top = 23
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edSalesRep: TcxDBTextEdit
      Left = 278
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 4
      Width = 37
    end
    object lblContractor: TcxLabel
      Left = 3
      Top = 45
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 65
      Top = 44
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 6
      Width = 250
    end
    object lblJobName: TcxLabel
      Left = 342
      Top = 23
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 399
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 8
      Width = 150
    end
    object edFinalizedDate: TcxDBDateEdit
      Left = 667
      Top = 23
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 9
      Width = 100
    end
    object edFinalizedAmount: TcxDBCurrencyEdit
      Left = 667
      Top = 46
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 10
      Width = 100
    end
    object lblJobLocation: TcxLabel
      Left = 326
      Top = 45
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 399
      Top = 44
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 12
      Width = 150
    end
    object edPart: TcxDBTextEdit
      Left = 173
      Top = 22
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 13
      Width = 40
    end
  end
  object pnlScheduling: TJvCaptionPanel [3]
    Left = 0
    Top = 119
    Width = 799
    Height = 216
    Align = alTop
    Buttons = []
    Caption = 'Scheduling Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label3: TLabel
      Left = 25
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
      OnClick = Label3Click
    end
    object Label1: TLabel
      Left = 44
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
      OnClick = Label1Click
    end
    object lblPlannedInstallDate: TcxLabel
      Left = 587
      Top = 23
      Caption = 'Planned Install'
      Style.TextColor = clDefault
      Transparent = True
    end
    object edPlannedInstallDate: TcxDBDateEdit
      Left = 667
      Top = 22
      DataBinding.DataField = 'planned_install_date'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.OnEditValueChanged = edPlannedShipDatePropertiesEditValueChanged
      Properties.OnInitPopup = edPlannedInstallDatePropertiesInitPopup
      TabOrder = 1
      OnEditing = edPlannedInstallDateEditing
      OnEnter = edPlannedInstallDateEnter
      Width = 100
    end
    object lblSiteReadyDate: TcxLabel
      Left = 58
      Top = 26
      Caption = 'Site Ready'
      Style.TextColor = clDefault
      Transparent = True
    end
    object lblCommittedDeliveryDate: TcxLabel
      Left = 282
      Top = 23
      Caption = 'Committed Delivery'
      Style.TextColor = clDefault
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Transparent = True
      Width = 97
      AnchorX = 379
    end
    object lblComments: TcxLabel
      Left = 10
      Top = 127
      Caption = 'Comments'
      Style.TextColor = clDefault
      Transparent = True
    end
    object memoComments: TcxDBMemo
      Left = 10
      Top = 141
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.OnEditValueChanged = edPlannedShipDatePropertiesEditValueChanged
      TabOrder = 5
      Height = 60
      Width = 210
    end
    object memoDelivery: TcxDBMemo
      Left = 226
      Top = 141
      DataBinding.DataField = 'delivery_comments'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.OnEditValueChanged = edPlannedShipDatePropertiesEditValueChanged
      TabOrder = 6
      Height = 60
      Width = 210
    end
    object lblDeliveryComments: TcxLabel
      Left = 226
      Top = 127
      Caption = 'Delivery Comments'
      Style.TextColor = clDefault
      Transparent = True
    end
    object lblDriver: TcxLabel
      Left = 80
      Top = 50
      Caption = 'Driver'
      Style.TextColor = clDefault
      Transparent = True
    end
    object edDriver: TcxDBTextEdit
      Left = 120
      Top = 49
      DataBinding.DataField = 'Driver'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.OnEditValueChanged = edPlannedShipDatePropertiesEditValueChanged
      TabOrder = 9
      Width = 100
    end
    object lblShipped: TcxLabel
      Left = 317
      Top = 50
      Caption = 'Delivery Date'
      Style.TextColor = clDefault
      Transparent = True
    end
    object edShipped: TcxDBDateEdit
      Left = 392
      Top = 49
      DataBinding.DataField = 'Shipped'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.OnEditValueChanged = edShippedPropertiesEditValueChanged
      TabOrder = 11
      Width = 100
    end
    object edSiteReady: TcxDBDateEdit
      Left = 120
      Top = 25
      DataBinding.DataField = 'Site_Ready_Date'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      TabOrder = 12
      Width = 100
    end
    object edCommittedDelivery: TcxDBDateEdit
      Left = 392
      Top = 22
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      TabOrder = 13
      Width = 100
    end
    object cxGrid3: TcxGrid
      Left = 102
      Top = 103
      Width = 665
      Height = 19
      TabOrder = 14
      object gvJobSuper: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvJobSuperEditing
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
      object cxGridLevel2: TcxGridLevel
        GridView = gvJobSuper
      end
    end
    object cxGrid4: TcxGrid
      Left = 102
      Top = 82
      Width = 665
      Height = 19
      TabOrder = 15
      object gvContractor: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvJobSuperEditing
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
      object cxGridLevel1: TcxGridLevel
        GridView = gvContractor
      end
    end
    object cxLabel1: TcxLabel
      Left = 526
      Top = 50
      Caption = 'Committed Install Complete'
      Style.TextColor = clDefault
      Transparent = True
    end
    object edCommittedINstall: TcxDBDateEdit
      Left = 667
      Top = 49
      DataBinding.DataField = 'Committed_CabInstall'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Enabled = False
      Properties.OnEditValueChanged = edShippedPropertiesEditValueChanged
      TabOrder = 17
      Width = 100
    end
    object rgPreSched: TcxDBRadioGroup
      Left = 446
      Top = 129
      Caption = '                   Pre-Scheduling Notes'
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
      Properties.OnEditValueChanged = edClosedByDeliveryPropertiesEditValueChanged
      Style.Edges = []
      TabOrder = 18
      Height = 72
      Width = 218
    end
    object memPreSched: TcxDBMemo
      Left = 508
      Top = 141
      DataBinding.DataField = 'PreSched_Notes'
      DataBinding.DataSource = frmDeliveryForecast.dsDelivery
      Properties.OnEditValueChanged = edPlannedShipDatePropertiesEditValueChanged
      TabOrder = 19
      Height = 60
      Width = 259
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [4]
    Left = 0
    Top = 335
    Width = 799
    Height = 79
    Align = alClient
    Buttons = []
    Caption = 'Date Change Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    Enabled = False
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    Visible = False
    object cxGrid1: TcxGrid
      Left = 1
      Top = 24
      Width = 791
      Height = 48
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
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object gvMasterChangeLogLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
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
          Width = 270
        end
        object gvMasterChangeLogCommit7: TcxGridDBColumn
          DataBinding.FieldName = 'Commit7'
          DataBinding.IsNullValueType = True
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object gvMasterChangeLogSite7: TcxGridDBColumn
          DataBinding.FieldName = 'Site7'
          DataBinding.IsNullValueType = True
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
      end
      object cxGridLevel3: TcxGridLevel
        GridView = gvMasterChangeLog
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 262
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 294
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 230
    Top = 8
  end
  object spSendSQLEmail: TADOStoredProc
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
    Left = 264
    Top = 176
  end
end
