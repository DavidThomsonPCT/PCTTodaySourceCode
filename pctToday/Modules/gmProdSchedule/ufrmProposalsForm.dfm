object frmProposalsForm: TfrmProposalsForm
  Left = 2656
  Top = 22
  Caption = 'Proposals Data Entry Form'
  ClientHeight = 785
  ClientWidth = 916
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
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 916
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmProdSchedule.imgList
    ParentColor = False
    TabOrder = 0
    ExplicitWidth = 912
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
    object btnCloseBid: TToolButton
      Left = 141
      Top = 0
      Hint = 'Close Bid'
      Caption = 'Close Bid'
      ImageIndex = 14
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCloseBidClick
    end
    object ToolButton5: TToolButton
      Left = 180
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 916
    Height = 239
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
    TabOrder = 1
    object lblJobnum: TcxLabel
      Left = 38
      Top = 33
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 70
    end
    object edJobnum: TcxDBTextEdit
      Left = 76
      Top = 32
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
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 75
    end
    object lblPart: TcxLabel
      Left = 190
      Top = 33
      Caption = 'Part'
      Transparent = True
    end
    object lblContractor: TcxLabel
      Left = 14
      Top = 60
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 70
    end
    object edContractor: TcxDBTextEdit
      Left = 76
      Top = 59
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
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 190
    end
    object lblJobName: TcxLabel
      Left = 19
      Top = 87
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 70
    end
    object edJobName: TcxDBTextEdit
      Left = 76
      Top = 86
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
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 190
    end
    object edPart: TcxDBTextEdit
      Left = 220
      Top = 32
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
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 46
    end
    object cxLabel1: TcxLabel
      Left = 6
      Top = 114
      Caption = 'Job Location'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 70
    end
    object edJobLocation: TcxDBTextEdit
      Left = 76
      Top = 113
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
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 190
    end
    object cxLabel2: TcxLabel
      Left = 38
      Top = 141
      Caption = 'Stage'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 70
    end
    object cxLabel3: TcxLabel
      Left = 346
      Top = 33
      Caption = '# of Units'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edNumUnits: TcxDBTextEdit
      Left = 404
      Top = 32
      DataBinding.DataField = 'Number_Of_Units'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      TabOrder = 12
      Width = 100
    end
    object cxLabel4: TcxLabel
      Left = 345
      Top = 60
      Caption = '# of Plans'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edNumPlans: TcxDBTextEdit
      Left = 404
      Top = 59
      DataBinding.DataField = 'NumOfPlans'
      DataBinding.DataSource = dsProductionProcess
      Properties.Alignment.Horz = taCenter
      TabOrder = 14
      Width = 100
    end
    object edNumModels: TcxDBTextEdit
      Left = 404
      Top = 86
      DataBinding.DataField = 'NumOfModels'
      DataBinding.DataSource = dsProductionProcess
      Properties.Alignment.Horz = taCenter
      TabOrder = 15
      Width = 100
    end
    object cxLabel6: TcxLabel
      Left = 337
      Top = 87
      Caption = '# of Models'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object dbModelHome: TcxDBDateEdit
      Left = 404
      Top = 167
      DataBinding.DataField = 'ModelHomeStart'
      DataBinding.DataSource = dsProductionProcess
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 17
      Width = 100
    end
    object cxLabel7: TcxLabel
      Left = 309
      Top = 168
      Caption = 'Model Home Start'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 398
    end
    object cxLabel11: TcxLabel
      Left = 297
      Top = 114
      Caption = 'Home Sq. Ft. Range'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edHomeRange: TcxDBTextEdit
      Left = 404
      Top = 113
      DataBinding.DataField = 'HomeSqFtRange'
      DataBinding.DataSource = dsProductionProcess
      Properties.Alignment.Horz = taCenter
      TabOrder = 20
      Width = 100
    end
    object cxLabel12: TcxLabel
      Left = 287
      Top = 141
      Caption = 'Est. Sales Price Range'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edSalesRange: TcxDBTextEdit
      Left = 404
      Top = 140
      DataBinding.DataField = 'SalesPriceRange'
      DataBinding.DataSource = dsProductionProcess
      Properties.Alignment.Horz = taCenter
      TabOrder = 22
      Width = 100
    end
    object cbProdSalesInitial: TcxDBComboBox
      Left = 404
      Top = 194
      DataBinding.DataField = 'ProposalSalesInitial'
      DataBinding.DataSource = dsProductionProcess
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'JB'
        'PT')
      TabOrder = 23
      Width = 100
    end
    object cxLabel14: TcxLabel
      Left = 303
      Top = 195
      Caption = 'Project Sales Initial'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 398
    end
    object gbProductLines: TGroupBox
      Left = 515
      Top = 24
      Width = 394
      Height = 208
      Align = alRight
      Caption = 'Product Lines Summary'
      TabOrder = 25
      ExplicitLeft = 511
      object grdPLSummary: TcxGrid
        Left = 6
        Top = 14
        Width = 415
        Height = 187
        TabOrder = 0
        object tvPLSummary: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsProductLineSummary
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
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
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvPLSummaryProductLine: TcxGridDBColumn
            Caption = 'Product Line'
            DataBinding.FieldName = 'ProductLine'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvPLSummaryProductLineStylesGetContentStyle
            Width = 100
          end
          object tvPLSummaryProductSalesRep: TcxGridDBColumn
            Caption = 'Rep'
            DataBinding.FieldName = 'ProductSalesRep'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object tvPLSummarySortOrder: TcxGridDBColumn
            Caption = 'Sort Order'
            DataBinding.FieldName = 'SortOrder'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvPLSummaryStageDate: TcxGridDBColumn
            Caption = 'Stage Date'
            DataBinding.FieldName = 'StageDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvPLSummaryStage: TcxGridDBColumn
            Caption = 'Current Stage'
            DataBinding.FieldName = 'Stage'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn
            Caption = 'Cmitd Delv'
            DataBinding.FieldName = 'CommittedDeliveryDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
        end
        object lvPLSummary: TcxGridLevel
          GridView = tvPLSummary
        end
      end
    end
    object edtStage: TcxDBLookupComboBox
      Left = 76
      Top = 140
      DataBinding.DataField = 'Stage'
      DataBinding.DataSource = dsProductionProcess
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Name'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsStages
      TabOrder = 26
      Width = 190
    end
    object edtBidAmount: TcxDBCurrencyEdit
      Left = 76
      Top = 194
      DataBinding.DataField = 'bidamount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 27
      Width = 121
    end
    object edtbidsubmitted: TcxDBDateEdit
      Left = 76
      Top = 167
      DataBinding.DataField = 'bidsubmitted'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 28
      Width = 121
    end
    object cxLabel5: TcxLabel
      Left = 26
      Top = 167
      Caption = 'Bid Date'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 70
    end
    object cxLabel8: TcxLabel
      Left = 12
      Top = 195
      Caption = 'Bid Amount'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 70
    end
  end
  object pnlContacts: TJvCaptionPanel
    Left = 0
    Top = 278
    Width = 916
    Height = 184
    Align = alTop
    Buttons = []
    Caption = 'Contact Information:'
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
    ExplicitWidth = 912
    object grdContacts: TcxGrid
      Left = 1
      Top = 24
      Width = 908
      Height = 153
      Align = alClient
      TabOrder = 0
      LookAndFeel.NativeStyle = False
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 904
      object tvContacts: TcxGridDBTableView
        OnMouseDown = tvContactsMouseDown
        Navigator.Buttons.CustomButtons = <>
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
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvContactsEditing
        DataController.DataSource = dsLeadsContacts
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvContactsName
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnSorting = False
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        object tvContactsID: TcxGridDBColumn
          Caption = 'Contact ID'
          DataBinding.FieldName = 'ContactID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvContactsName: TcxGridDBColumn
          DataBinding.FieldName = 'Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 130
        end
        object tvContactsTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 120
        end
        object tvContactsPhone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 105
        end
        object tvContactsCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 105
        end
        object tvContactsFax: TcxGridDBColumn
          DataBinding.FieldName = 'Fax'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 105
        end
        object tvContactsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.Prefix = 'MailTo:'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.cxStyle4
          Width = 315
        end
        object tvContactsType: TcxGridDBColumn
          Caption = 'Contact Type'
          DataBinding.FieldName = 'Contact_Type'
          DataBinding.IsNullValueType = True
          Visible = False
          Width = 75
        end
      end
      object lvContacts: TcxGridLevel
        GridView = tvContacts
      end
    end
  end
  object pnlFollowUp: TJvCaptionPanel
    Left = 0
    Top = 462
    Width = 916
    Height = 323
    Align = alClient
    Buttons = []
    Caption = 'Follow-Up Information'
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
    ExplicitWidth = 912
    ExplicitHeight = 322
    object grdFollowUps: TcxGrid
      Left = 1
      Top = 24
      Width = 908
      Height = 292
      Align = alClient
      TabOrder = 0
      LookAndFeel.NativeStyle = False
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 904
      ExplicitHeight = 291
      object tvFollowUps: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvFollowUpsCanFocusRecord
        OnEditing = tvFollowUpsEditing
        OnEditKeyDown = tvFollowUpsEditKeyDown
        DataController.DataSource = dsFollowUp
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
        OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
        object tvFollowUpsLogin_Date: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'datelogged'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object tvFollowUpsUser_Name: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'userlogged'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 75
        end
        object tvFollowUpsFollowUpSource: TcxGridDBColumn
          Caption = 'Team'
          DataBinding.FieldName = 'FollowUpSource'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Cab'
            'APP'
            'SS'
            'FL'
            'DS'
            'WC')
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvFollowUpsContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvFollowUpsComments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'why'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 392
        end
        object tvFollowUpsActionTaken: TcxGridDBColumn
          Caption = 'Action Taken'
          DataBinding.FieldName = 'ActionTaken'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownWidth = 150
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'ActionTaken'
            end>
          Properties.ListSource = dsActionTaken
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvFollowUpsFollowUp_Date: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'changeto'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvFollowUps: TcxGridLevel
        GridView = tvFollowUps
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 490
    Top = 6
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
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Selections Schedule Form')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45385.537073541670000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object spUpdateProductionStages: TADOStoredProc
    Connection = dmProdSchedule.dbMPCS
    ProcedureName = 'spUpdateProductionStages;1'
    Parameters = <>
    Left = 192
    Top = 368
  end
  object dsProductLineSummary: TDataSource
    DataSet = spViewProductLines
    Left = 555
    Top = 169
  end
  object alDB: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = alDBUpdate
    Left = 336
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
  object qryActionTaken: TADOQuery
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM FollowupActions'
      'ORDER BY ActionTaken')
    Left = 672
    Top = 594
  end
  object dsActionTaken: TDataSource
    DataSet = qryActionTaken
    Left = 672
    Top = 650
  end
  object datFollowUp: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datFollowUpBeforePost
    OnNewRecord = datFollowUpNewRecord
    CommandText = 'SELECT * '#13#10'FROM ChangeLog'#13#10'WHERE JobID_New = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 352372
      end>
    Left = 168
    Top = 492
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUp
    Left = 168
    Top = 548
  end
  object qryStages: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT Name '#13#10'FROM Production_Reference '#13#10'WHERE Step is NULL '#13#10'O' +
      'RDER BY Stage, Step'
    Parameters = <>
    Left = 576
    Top = 596
  end
  object dsStages: TDataSource
    DataSet = qryStages
    Left = 576
    Top = 652
  end
  object datProductionProcess: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datProductionProcessNewRecord
    CommandText = 'SELECT * '#13#10'FROM Production_Process '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 56
    Top = 492
  end
  object dsProductionProcess: TDataSource
    DataSet = datProductionProcess
    Left = 56
    Top = 548
  end
  object qryJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',' +
      'JD.Job_Name'#13#10#9',JD.Contractor'#13#10#9',JD.ContractorID'#13#10#9',JD.ArchitectI' +
      'D'#13#10#9',JD.DesignerID'#13#10#9',JD.Job_Location'#13#10#9',CTL.bidtype'#13#10#9',CTL.bidl' +
      'ogtype'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',CTL.SuitePOBox'#13#10#9 +
      ',CTL.CustomerJobStatus'#13#10#9',CTL.State'#13#10#9',CTL.Zip'#13#10#9',CTL.Comments'#13#10 +
      #9',CTL.LFbid'#13#10#9',CTL.bidsubmitted'#13#10#9',CTL.bidamount'#13#10#9',CTL.Closet_B' +
      'id'#13#10#9',CTL.Closet_Bid_Amount'#13#10#9',CTL.loggedin'#13#10#9',CTL.LoggedInBy'#13#10'F' +
      'ROM PCJobData JD'#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = ' +
      'JD.ID'#13#10'WHERE JD.ID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3989130000c
      end>
    Left = 266
    Top = 70
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 266
    Top = 117
  end
  object qryLeadsContacts: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM Leads_Contacts'#13#10'WHERE ContractorID = :ContractorI' +
      'D'#13#10#9'AND CloseDate IS NULL'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 368
    Top = 492
  end
  object dsLeadsContacts: TDataSource
    DataSet = qryLeadsContacts
    Left = 368
    Top = 548
  end
  object datCustomTeamLog: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CommandText = 
      'SELECT JobNum, Number_Of_Units '#13#10'FROM customteamlog'#13#10'WHERE JobNu' +
      'm = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 264
    Top = 492
  end
  object dsCustomTeamLog: TDataSource
    DataSet = datCustomTeamLog
    Left = 264
    Top = 548
  end
  object spViewProductLines: TADOStoredProc
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    ProcedureName = 'spViewProductLineswithAM;1'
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
        Value = 40616
      end
      item
        Name = '@HIDEBLANK'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = False
      end>
    Prepared = True
    Left = 556
    Top = 121
  end
  object srProductLines: TcxStyleRepository
    Left = 644
    Top = 128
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
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
    object styAccountManager: TcxStyle
      AssignedValues = [svColor]
      Color = 4774911
    end
    object styAdmin: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 33603839
    end
  end
  object cxEditRepository1: TcxEditRepository
    Left = 384
    Top = 686
    PixelsPerInch = 96
  end
end
