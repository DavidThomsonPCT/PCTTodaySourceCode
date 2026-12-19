object frmHelpDeskDEF: TfrmHelpDeskDEF
  Left = 2254
  Top = 160
  Caption = 'Help Desk Data Entry Form'
  ClientHeight = 866
  ClientWidth = 774
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 13
  object pnlFollowUp: TJvCaptionPanel
    Left = 0
    Top = 611
    Width = 774
    Height = 255
    Align = alClient
    Buttons = []
    Caption = 'Follow Up Information'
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
    TabOrder = 3
    object grdFollowUp: TcxGrid
      Left = 1
      Top = 24
      Width = 766
      Height = 224
      Align = alClient
      TabOrder = 0
      object tvFollowUp: TcxGridDBTableView
        OnKeyDown = tvFollowUpKeyDown
        OnCanFocusRecord = tvFollowUpCanFocusRecord
        OnEditing = tvFollowUpEditing
        OnEditKeyDown = tvFollowUpEditKeyDown
        DataController.DataSource = dsFollowUps
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvFollowUpLoggedInDate
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentEven = dmHelpDesk.styOddRow
        OnColumnHeaderClick = tvFollowUpColumnHeaderClick
        object tvFollowUpID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          Width = 58
        end
        object tvFollowUpLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvFollowUpLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvFollowUpContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 98
        end
        object tvFollowUpFollowUpTypeID: TcxGridDBColumn
          Caption = 'Type'
          DataBinding.FieldName = 'FollowUpTypeID'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Addtional Info'
              ImageIndex = 0
              Value = 1
            end
            item
              Description = 'No Addition Info'
              Value = 0
            end
            item
            end>
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvFollowUpComments: TcxGridDBColumn
          Caption = 'Help Desk Comments'
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 325
        end
        object tvFollowUpFollowUpDate: TcxGridDBColumn
          Caption = 'Follow Up Date'
          DataBinding.FieldName = 'FollowUpDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 65
        end
      end
      object lvFollowUp: TcxGridLevel
        GridView = tvFollowUp
      end
    end
  end
  object pnlRequest: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 774
    Height = 248
    Align = alTop
    Buttons = []
    Caption = 'Stage 1 - Request'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object lblRequestedBy: TLabel
      Left = 55
      Top = 154
      Width = 67
      Height = 13
      Alignment = taRightJustify
      Caption = 'Requested By'
    end
    object Label1: TLabel
      Left = 440
      Top = 154
      Width = 66
      Height = 13
      Alignment = taRightJustify
      Caption = 'Request Date'
    end
    object Label3: TLabel
      Left = 68
      Top = 26
      Width = 53
      Height = 13
      Alignment = taRightJustify
      Caption = 'Description'
    end
    object Label5: TLabel
      Left = 42
      Top = 181
      Width = 80
      Height = 13
      Alignment = taRightJustify
      Caption = 'File Attachments'
      Transparent = False
    end
    object memDescription: TcxDBMemo
      Left = 128
      Top = 23
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsHelpdesk
      Properties.ScrollBars = ssVertical
      TabOrder = 0
      OnDblClick = memDescriptionDblClick
      Height = 122
      Width = 535
    end
    object cbRequestedDate: TcxDBDateEdit
      Left = 513
      Top = 151
      DataBinding.DataField = 'RequestedDate'
      DataBinding.DataSource = dsHelpdesk
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Kind = ckDateTime
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 150
    end
    object lbFileList: TListBox
      Left = 128
      Top = 178
      Width = 535
      Height = 57
      ItemHeight = 13
      TabOrder = 3
    end
    object btnRFAadd: TBitBtn
      Left = 672
      Top = 178
      Width = 50
      Height = 21
      Hint = 'Add files to the above list.'
      Caption = 'Add'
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
      TabOrder = 4
      OnClick = btnRFAaddClick
    end
    object btnRFAremove: TBitBtn
      Left = 672
      Top = 214
      Width = 50
      Height = 21
      Hint = 'Remove files from the above list'
      Caption = 'Del'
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
      TabOrder = 5
      OnClick = btnRFAremoveClick
    end
    object cbRequestedBy: TcxDBLookupComboBox
      Left = 128
      Top = 151
      DataBinding.DataField = 'RequestedBy'
      DataBinding.DataSource = dsHelpdesk
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'FullName'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRequestedBy
      TabOrder = 1
      Width = 221
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 435
    Width = 774
    Height = 176
    Align = alTop
    Buttons = []
    Caption = 'Stage 3 - In Process'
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
    object Label14: TLabel
      Left = 72
      Top = 52
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Resolution'
    end
    object Label12: TLabel
      Left = 75
      Top = 120
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Closed By'
    end
    object Label13: TLabel
      Left = 297
      Top = 120
      Width = 23
      Height = 13
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object Label11: TLabel
      Left = 58
      Top = 25
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Processed By'
    end
    object Label17: TLabel
      Left = 432
      Top = 25
      Width = 75
      Height = 13
      Alignment = taRightJustify
      Caption = 'Processed Date'
    end
    object Label2: TLabel
      Left = 491
      Top = 120
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task Time'
    end
    object Label10: TLabel
      Left = 60
      Top = 147
      Width = 62
      Height = 13
      Alignment = taRightJustify
      Caption = 'Helpdesk KPI'
    end
    object Label19: TLabel
      Left = 448
      Top = 147
      Width = 72
      Height = 13
      Alignment = taRightJustify
      Caption = 'User Approved'
    end
    object memResolution: TcxDBMemo
      Left = 128
      Top = 49
      DataBinding.DataField = 'Resolution'
      DataBinding.DataSource = dsHelpdesk
      TabOrder = 2
      OnDblClick = memDescriptionDblClick
      Height = 62
      Width = 535
    end
    object cbClosedDate: TcxDBDateEdit
      Left = 326
      Top = 117
      DataBinding.DataField = 'CloseDate'
      DataBinding.DataSource = dsHelpdesk
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Kind = ckDateTime
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 150
    end
    object cbProcessedDate: TcxDBDateEdit
      Left = 513
      Top = 22
      DataBinding.DataField = 'ProcessedDate'
      DataBinding.DataSource = dsHelpdesk
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Kind = ckDateTime
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 150
    end
    object cbNotifyRequestor: TcxCheckBox
      Left = 598
      Top = 117
      Caption = 'Notify Requestor?'
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbEmailNotifyAssigneePropertiesEditValueChanged
      State = cbsChecked
      TabOrder = 3
    end
    object edTaskTime: TcxDBTextEdit
      Left = 544
      Top = 117
      DataBinding.DataField = 'TimeSpent'
      DataBinding.DataSource = dsHelpdesk
      TabOrder = 6
      Width = 39
    end
    object cbProcessedBy: TcxDBLookupComboBox
      Left = 128
      Top = 22
      DataBinding.DataField = 'ProcessedBy'
      DataBinding.DataSource = dsHelpdesk
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'FullName'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProcessedBy
      Properties.OnEditValueChanged = cbProcessedByPropertiesEditValueChanged
      TabOrder = 0
      OnEnter = cbProcessedByEnter
      Width = 145
    end
    object cbClosedBy: TcxDBLookupComboBox
      Left = 128
      Top = 117
      DataBinding.DataField = 'ClosedBy'
      DataBinding.DataSource = dsHelpdesk
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'FullName'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsClosedBy
      Properties.OnEditValueChanged = cbClosedByPropertiesEditValueChanged
      TabOrder = 4
      OnEnter = cbClosedByEnter
      Width = 149
    end
    object cbKPICategoryID: TcxDBLookupComboBox
      Left = 128
      Top = 144
      DataBinding.DataField = 'KPICategoryID'
      DataBinding.DataSource = dsHelpdesk
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsKPICate
      TabOrder = 7
      Width = 221
    end
    object edtUserApproved: TcxDBTextEdit
      Left = 526
      Top = 144
      DataBinding.DataField = 'UserApproved'
      DataBinding.DataSource = dsHelpdesk
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 35
    end
  end
  object JvCaptionPanel4: TJvCaptionPanel
    Left = 0
    Top = 289
    Width = 774
    Height = 146
    Align = alTop
    Buttons = []
    Caption = 'Stage 2 - Assigned'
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
    object Label4: TLabel
      Left = 65
      Top = 75
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Assigned To'
    end
    object Label9: TLabel
      Left = 98
      Top = 49
      Width = 25
      Height = 13
      Alignment = taRightJustify
      Caption = 'Level'
    end
    object Label15: TLabel
      Left = 437
      Top = 25
      Width = 70
      Height = 13
      Alignment = taRightJustify
      Caption = 'Main Category'
    end
    object Label8: TLabel
      Left = 438
      Top = 95
      Width = 69
      Height = 13
      Alignment = taRightJustify
      Caption = 'Assigned Date'
    end
    object Label16: TLabel
      Left = 441
      Top = 49
      Width = 66
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sub Category'
    end
    object Label18: TLabel
      Left = 449
      Top = 119
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Assigned By'
    end
    object Label6: TLabel
      Left = 473
      Top = 72
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project'
    end
    object Label7: TLabel
      Left = 70
      Top = 25
      Width = 53
      Height = 13
      Alignment = taRightJustify
      Caption = 'Issue Type'
    end
    object cbEmailNotifyAssignee: TcxCheckBox
      Left = 128
      Top = 118
      Caption = 'Notify Assigned To?'
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbEmailNotifyAssigneePropertiesEditValueChanged
      TabOrder = 5
    end
    object cbAssignedDate: TcxDBDateEdit
      Left = 513
      Top = 92
      DataBinding.DataField = 'AssignedDate'
      DataBinding.DataSource = dsHelpdesk
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Kind = ckDateTime
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 150
    end
    object cbProject: TcxDBCheckBox
      Left = 512
      Top = 68
      DataBinding.DataField = 'Project'
      DataBinding.DataSource = dsHelpdesk
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      TabOrder = 8
      Width = 17
    end
    object cbAssignedAcknowledged: TcxDBCheckBox
      Left = 128
      Top = 96
      Caption = 'Assignment Acknowledged'
      DataBinding.DataField = 'AssignedAcknowledged'
      DataBinding.DataSource = dsHelpdesk
      Properties.NullStyle = nssUnchecked
      TabOrder = 4
    end
    object cbType: TcxDBLookupComboBox
      Left = 513
      Top = 22
      DataBinding.DataField = 'Type'
      DataBinding.DataSource = dsHelpdesk
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'Type'
      Properties.ListColumns = <
        item
          FieldName = 'Type'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsType
      Properties.OnChange = cbTypePropertiesChange
      TabOrder = 6
      Width = 150
    end
    object cbCategory: TcxDBLookupComboBox
      Left = 513
      Top = 47
      DataBinding.DataField = 'Category'
      DataBinding.DataSource = dsHelpdesk
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'Category'
      Properties.ListColumns = <
        item
          FieldName = 'Category'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSubCategory
      TabOrder = 7
      Width = 150
    end
    object cbRating: TcxDBLookupComboBox
      Left = 129
      Top = 47
      DataBinding.DataField = 'Rating'
      DataBinding.DataSource = dsHelpdesk
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'Rating'
      Properties.ListColumns = <
        item
          FieldName = 'Rating'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRating
      TabOrder = 1
      Width = 148
    end
    object cbAssignedTo: TcxDBLookupComboBox
      Left = 129
      Top = 72
      DataBinding.DataField = 'AssignedTo'
      DataBinding.DataSource = dsHelpdesk
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'FullName'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsAssignedTo
      Properties.OnCloseUp = cbAssignedToPropertiesCloseUp
      TabOrder = 2
      Width = 148
    end
    object edtAssignedBy: TcxDBTextEdit
      Left = 513
      Top = 116
      DataBinding.DataField = 'AssignedBy'
      DataBinding.DataSource = dsHelpdesk
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 150
    end
    object btnUnAssign: TButton
      Left = 283
      Top = 72
      Width = 75
      Height = 22
      Caption = 'Un-Assign'
      TabOrder = 3
      OnClick = btnUnAssignClick
    end
    object cbIssueTypeID: TcxDBLookupComboBox
      Left = 129
      Top = 22
      DataBinding.DataField = 'IssueTypeID'
      DataBinding.DataSource = dsHelpdesk
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'IssueType'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsIssueTypes
      TabOrder = 0
      Width = 148
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 774
    Height = 41
    Align = alTop
    TabOrder = 4
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 219
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clMenuBar
      GradientEndColor = clLime
      Images = dmHelpDesk.imgList
      ParentColor = False
      TabOrder = 0
      Transparent = False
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
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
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
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 6
        Style = tbsSeparator
      end
    end
    object btnSeatingChart: TButton
      Left = 601
      Top = 9
      Width = 124
      Height = 25
      Caption = 'Seating Chart'
      TabOrder = 1
      OnClick = btnSeatingChartClick
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 288
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.CenterOnPageV = True
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 170
      PrinterPage.GrayShading = True
      PrinterPage.Header = 170
      PrinterPage.Margins.Bottom = 430
      PrinterPage.Margins.Left = 340
      PrinterPage.Margins.Right = 290
      PrinterPage.Margins.Top = 440
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.Background.BkColor = clBlack
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageFooter.Font.Charset = ANSI_CHARSET
      PrinterPage.PageFooter.Font.Color = clBlack
      PrinterPage.PageFooter.Font.Height = -11
      PrinterPage.PageFooter.Font.Name = 'Verdana'
      PrinterPage.PageFooter.Font.Style = []
      PrinterPage.PageHeader.Background.BkColor = clSkyBlue
      PrinterPage.PageHeader.Background.Brush.Color = clBlack
      PrinterPage.PageHeader.Background.Mode = bmBrushBitmap
      PrinterPage.PageHeader.Background.Picture.Data = {
        36010000424D3601000000000000360000002800000008000000080000000100
        2000000000000001000000000000000000000000000000000000F0CAA600F0CA
        A600F0CAA60000000000F0CAA600F0CAA600F0CAA600F0CAA600F0CAA600F0CA
        A600F0CAA60000000000F0CAA600F0CAA600F0CAA600F0CAA600000000000000
        0000000000000000000000000000000000000000000000000000F0CAA600F0CA
        A600F0CAA600F0CAA600F0CAA600F0CAA600F0CAA60000000000F0CAA600F0CA
        A600F0CAA600F0CAA600F0CAA600F0CAA600F0CAA60000000000F0CAA600F0CA
        A600F0CAA600F0CAA600F0CAA600F0CAA600F0CAA60000000000000000000000
        0000000000000000000000000000000000000000000000000000F0CAA600F0CA
        A600F0CAA60000000000F0CAA600F0CAA600F0CAA600F0CAA600}
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Help Desk Data Entry Form')
      PrinterPage.PageHeader.Font.Charset = ANSI_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -15
      PrinterPage.PageHeader.Font.Name = 'Verdana'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45726.461534305560000000
      ShrinkToPageWidth = True
      OptionsPagination.ControlDetails = False
      OptionsPagination.Controls = False
      OptionsTransparent.Graphics = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object JvOpenDialog1: TJvOpenDialog
    Filter = 'All Files|*.*'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Height = 447
    Width = 563
    Left = 454
    Top = 73
  end
  object dsHelpdesk: TDataSource
    DataSet = datHelpdesk
    Left = 256
    Top = 355
  end
  object ActionList1: TActionList
    Images = dmHelpDesk.imgList
    OnUpdate = ActionList1Update
    Left = 384
    Top = 355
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
  object dsFollowUps: TDataSource
    DataSet = datFollowUps
    Left = 104
    Top = 767
  end
  object dsRequestedBy: TDataSource
    DataSet = qryRequestedBy
    Left = 227
    Top = 73
  end
  object dsType: TDataSource
    DataSet = qryType
    Left = 200
    Top = 784
  end
  object dsSubCategory: TDataSource
    DataSet = qrySubCategory
    Left = 264
    Top = 784
  end
  object dsRating: TDataSource
    DataSet = qryRating
    Left = 233
    Top = 784
  end
  object dsAssignedTo: TDataSource
    DataSet = qryAssignedTo
    Left = 329
    Top = 784
  end
  object dsProcessedBy: TDataSource
    DataSet = qryProcessedBy
    Left = 297
    Top = 784
  end
  object dsClosedBy: TDataSource
    DataSet = qryClosedBy
    Left = 360
    Top = 784
  end
  object dsIssueTypes: TDataSource
    DataSet = qryIssueTypes
    Left = 392
    Top = 784
  end
  object dsKPICate: TDataSource
    DataSet = qryKPICate
    Left = 424
    Top = 784
  end
  object qryRequestedBy: TFDQuery
    Connection = dmHelpDesk.conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT FullName '
      'FROM gasBinder.dbo.Users '
      'WHERE Status = '#39'Enabled'#39' '
      'ORDER BY FullName'
      '')
    Left = 200
    Top = 73
  end
  object datHelpdesk: TFDQuery
    AfterOpen = datHelpdeskAfterOpen
    BeforePost = datHelpdeskBeforePost
    AfterPost = datHelpdeskAfterPost
    OnNewRecord = datHelpdeskNewRecord
    Connection = dmHelpDesk.conITAssets
    SQL.Strings = (
      'SELECT H.*'
      #9',CASE WHEN H.UserHappy IS NOT NULL THEN '#39'Yes'#39' '
      #9#9'WHEN CL.HelpdeskID IS NOT NULL THEN '#39'No'#39
      #9'ELSE NULL END AS UserApproved'
      #9',CL.HelpdeskID'
      'FROM Helpdesk H'
      'LEFT OUTER JOIN ('
      '    SELECT ID'
      '        ,HelpDeskID'
      '    FROM HelpDesk_ChangeLog AS LF1'
      '    WHERE (ID = ('
      '                SELECT MAX(ID) AS MaxID'
      '                FROM HelpDesk_ChangeLog AS LF2'
      
        '                WHERE (LF2.HelpdeskID = LF1.HelpdeskID AND Comme' +
        'nts = '#39'Re-opened by User'#39')'
      
        '                GROUP BY HelpdeskID))) CL ON CL.HelpdeskID = H.I' +
        'D'
      'WHERE H.ID = :HelpdeskID')
    Left = 224
    Top = 355
    ParamData = <
      item
        Name = 'HELPDESKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datFollowUps: TFDQuery
    AfterOpen = datFollowUpsAfterOpen
    BeforePost = datFollowUpsBeforePost
    OnNewRecord = datFollowUpsNewRecord
    Connection = dmHelpDesk.conITAssets
    SQL.Strings = (
      'SELECT *'
      'FROM Helpdesk_ChangeLog'
      'WHERE Helpdesk_ID = :HelpdeskID')
    Left = 104
    Top = 729
    ParamData = <
      item
        Name = 'HELPDESKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryKPICate: TFDQuery
    Connection = dmHelpDesk.conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM HelpdeskKPICategory')
    Left = 424
    Top = 753
  end
  object qryType: TFDQuery
    Connection = dmHelpDesk.conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Type '
      'FROM HelpDesk_Type '
      'ORDER BY Type')
    Left = 200
    Top = 753
  end
  object qryRating: TFDQuery
    Connection = dmHelpDesk.conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT Rating'
      'FROM Helpdesk'
      'ORDER BY Rating')
    Left = 232
    Top = 753
  end
  object qrySubCategory: TFDQuery
    Connection = dmHelpDesk.conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vTypeCategory'
      'ORDER BY Type, Category')
    Left = 264
    Top = 753
  end
  object qryProcessedBy: TFDQuery
    Connection = dmHelpDesk.conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT FullName'
      'FROM gasBinder.dbo.Users '
      'WHERE AllowHelpDesk = '#39'True'#39
      'ORDER BY FullName')
    Left = 296
    Top = 753
  end
  object qryAssignedTo: TFDQuery
    Connection = dmHelpDesk.conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT FullName, UserID'
      'FROM gasBinder.dbo.Users '
      'WHERE AllowHelpDesk = '#39'True'#39
      'ORDER BY FullName')
    Left = 328
    Top = 753
  end
  object qryClosedBy: TFDQuery
    Connection = dmHelpDesk.conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT FullName, UserID'
      'FROM gasBinder.dbo.Users '
      'WHERE AllowHelpDesk = '#39'True'#39
      'ORDER BY FullName')
    Left = 360
    Top = 753
  end
  object qryIssueTypes: TFDQuery
    Connection = dmHelpDesk.conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM IssueTypes')
    Left = 392
    Top = 752
  end
  object spSendSQLEmail: TFDStoredProc
    Connection = dmHelpDesk.conITAssets
    StoredProcName = '[IT Assets].dbo.spSendSQLEmail'
    Left = 512
    Top = 8
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@USER'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 3
        Name = '@RECIPIENTS'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 4
        Name = '@SUBJECT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 5
        Name = '@HTMLBODY'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 6
        Name = '@ATTACHMENT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end>
  end
  object updLinks: TFDCommand
    Connection = dmHelpDesk.conITAssets
    CommandText.Strings = (
      'UPDATE HelpDesk '
      #9'SET LinkToFiles = :Files'
      'WHERE ID = :HelpdeskID')
    ParamData = <
      item
        Name = 'FILES'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HELPDESKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 584
    Top = 459
  end
end
