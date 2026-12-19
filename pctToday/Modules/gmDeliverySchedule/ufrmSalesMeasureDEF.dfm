object frmSalesMeasureDEF: TfrmSalesMeasureDEF
  Left = 0
  Top = 0
  Caption = 'Sales Measure'
  ClientHeight = 624
  ClientWidth = 1581
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1581
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 125
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmDeliverySchedule.imgButtons
      ParentColor = False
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
      object ToolButton3: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 22
        Style = tbsSeparator
      end
    end
  end
  object pnlTop: TPanel
    Left = 0
    Top = 41
    Width = 1581
    Height = 243
    Align = alTop
    TabOrder = 1
    object pnlJobInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 584
      Height = 241
      Align = alLeft
      AutoDrag = False
      Buttons = []
      Caption = 'Job Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object gbJobInfo: TGroupBox
        Left = 2
        Top = 21
        Width = 273
        Height = 196
        Caption = 'Job Information'
        TabOrder = 0
        object lbljobnum: TLabel
          Left = 31
          Top = 25
          Width = 28
          Height = 15
          Caption = 'Job #'
        end
        object lblpart: TLabel
          Left = 167
          Top = 25
          Width = 21
          Height = 15
          Caption = 'Part'
        end
        object lblJobOwner: TLabel
          Left = 24
          Top = 112
          Width = 35
          Height = 15
          Caption = 'Owner'
        end
        object lblBuyer: TLabel
          Left = 29
          Top = 141
          Width = 30
          Height = 15
          Caption = 'Buyer'
        end
        object lblSalesRep: TLabel
          Left = 12
          Top = 53
          Width = 47
          Height = 15
          Caption = 'Cab. Rep'
        end
        object lbljobname: TLabel
          Left = 7
          Top = 83
          Width = 53
          Height = 15
          Caption = 'Job Name'
        end
        object edtOwner: TcxDBTextEdit
          Tag = 1
          Left = 64
          Top = 108
          DataBinding.DataField = 'Owner'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.TextColor = clWindowText
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 200
        end
        object edtBuyer: TcxDBTextEdit
          Tag = 1
          Left = 63
          Top = 137
          DataBinding.DataField = 'Buyer'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.TextColor = clWindowText
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 200
        end
        object edtSalesRep: TcxDBTextEdit
          Tag = 1
          Left = 64
          Top = 50
          DataBinding.DataField = 'Sales_Initial'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.TextColor = clWindowText
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 60
        end
        object edtJobNum: TcxDBTextEdit
          Tag = 1
          Left = 65
          Top = 21
          DataBinding.DataField = 'JobNum'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          ParentShowHint = False
          Properties.Alignment.Horz = taCenter
          ShowHint = False
          Style.TextColor = clWindowText
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 60
        end
        object edtPart: TcxDBTextEdit
          Tag = 1
          Left = 194
          Top = 21
          DataBinding.DataField = 'Part'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.TextColor = clWindowText
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 70
        end
        object edtJobName: TcxDBTextEdit
          Tag = 1
          Left = 64
          Top = 79
          DataBinding.DataField = 'job_name'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.TextColor = clWindowText
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 200
        end
      end
      object gbJobSiteInfo: TGroupBox
        Left = 283
        Top = 21
        Width = 285
        Height = 196
        Caption = 'Job Site Information'
        TabOrder = 1
        object lblcity: TLabel
          Left = 46
          Top = 112
          Width = 21
          Height = 15
          Caption = 'City'
        end
        object lblstate: TLabel
          Left = 39
          Top = 141
          Width = 26
          Height = 15
          Caption = 'State'
        end
        object lblzip: TLabel
          Left = 119
          Top = 141
          Width = 17
          Height = 15
          Caption = 'Zip'
        end
        object lblsuitepobox: TLabel
          Left = 27
          Top = 73
          Width = 38
          Height = 30
          Alignment = taRightJustify
          Caption = 'Suite / PO Box'
          WordWrap = True
        end
        object lblstreetname: TLabel
          Left = 21
          Top = 54
          Width = 48
          Height = 15
          Caption = 'St. Name'
        end
        object lblstreetnum: TLabel
          Left = 24
          Top = 24
          Width = 40
          Height = 15
          Caption = 'Street #'
        end
        object edtStreetNum: TcxDBTextEdit
          Tag = 1
          Left = 71
          Top = 21
          DataBinding.DataField = 'Street_Num'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 62
        end
        object edtCity: TcxDBTextEdit
          Tag = 1
          Left = 71
          Top = 108
          DataBinding.DataField = 'job_location'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 200
        end
        object edtState: TcxDBTextEdit
          Tag = 1
          Left = 71
          Top = 137
          DataBinding.DataField = 'state'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 35
        end
        object edtZip: TcxDBTextEdit
          Tag = 1
          Left = 139
          Top = 137
          DataBinding.DataField = 'zip'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 50
        end
        object edtSuitePOBox: TcxDBTextEdit
          Tag = 1
          Left = 71
          Top = 79
          DataBinding.DataField = 'suitepobox'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 62
        end
        object edtStreetName: TcxDBTextEdit
          Tag = 1
          Left = 71
          Top = 50
          DataBinding.DataField = 'Street_Name'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 200
        end
      end
    end
    object pnlContacts: TJvCaptionPanel
      Left = 585
      Top = 1
      Width = 995
      Height = 241
      Align = alClient
      AutoDrag = False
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
      TabOrder = 1
      object grdJobContacts: TcxGrid
        Left = 1
        Top = 24
        Width = 987
        Height = 210
        Align = alClient
        TabOrder = 0
        object tvJobContacts: TcxGridDBTableView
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
          Styles.ContentOdd = dmDeliverySchedule.styOdd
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
            Width = 120
          end
          object tvJobContactsFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 120
          end
          object tvJobContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 120
          end
          object tvJobContactsPhone: TcxGridDBColumn
            Caption = 'Office'
            DataBinding.FieldName = 'Phone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 225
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
            Width = 145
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
  end
  object pnlMain: TPanel
    Left = 0
    Top = 284
    Width = 1581
    Height = 340
    Align = alClient
    TabOrder = 2
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 1219
      Top = 1
      Width = 361
      Height = 338
      Align = alRight
      AutoDrag = False
      Buttons = []
      Caption = 'Sales Measure'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label5: TLabel
        Left = 89
        Top = 31
        Width = 92
        Height = 13
        Alignment = taRightJustify
        Caption = 'Ready for Measure'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label6: TLabel
        Left = 158
        Top = 57
        Width = 23
        Height = 13
        Alignment = taRightJustify
        Caption = 'Date'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label8: TLabel
        Left = 169
        Top = 86
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 71
        Top = 125
        Width = 110
        Height = 13
        Alignment = taRightJustify
        Caption = 'Scheduled for Measure'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label10: TLabel
        Left = 68
        Top = 154
        Width = 113
        Height = 13
        Alignment = taRightJustify
        Caption = 'First Measure Complete'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 62
        Top = 180
        Width = 119
        Height = 13
        Alignment = taRightJustify
        Caption = 'Second Measure Needed'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label15: TLabel
        Left = 68
        Top = 204
        Width = 113
        Height = 13
        Alignment = taRightJustify
        Caption = 'Ready for 2nd Measure'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label12: TLabel
        Left = 24
        Top = 230
        Width = 157
        Height = 13
        Alignment = taRightJustify
        Caption = 'Second Scheduled Measure Date'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label13: TLabel
        Left = 22
        Top = 259
        Width = 159
        Height = 13
        Alignment = taRightJustify
        Caption = 'Second Measure Completed Date'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label14: TLabel
        Left = 90
        Top = 296
        Width = 91
        Height = 13
        Alignment = taRightJustify
        Caption = 'Final Field Measure'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object ckReadyForMeasure: TcxCheckBox
        Left = 187
        Top = 29
        Enabled = False
        Properties.OnEditValueChanged = ckReadyForMeasurePropertiesEditValueChanged
        Style.TransparentBorder = False
        TabOrder = 0
      end
      object edtReadyForMeasureDate: TcxDBDateEdit
        Left = 187
        Top = 52
        DataBinding.DataField = 'ReadyForMeasureDate'
        DataBinding.DataSource = dsJobFieldMeasure
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object edtReadyForMeasureBy: TcxDBTextEdit
        Left = 187
        Top = 81
        DataBinding.DataField = 'ReadyForMeasureBy'
        DataBinding.DataSource = dsJobFieldMeasure
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 121
      end
      object edtScheduledForMeasure: TcxDBDateEdit
        Left = 187
        Top = 120
        DataBinding.DataField = 'ScheduledForMeasure'
        DataBinding.DataSource = dsJobFieldMeasure
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 121
      end
      object edtFirstMeasureCompleted: TcxDBDateEdit
        Left = 187
        Top = 149
        DataBinding.DataField = 'FirstMeasureCompleted'
        DataBinding.DataSource = dsJobFieldMeasure
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 121
      end
      object ckSecondMeasureNeeded: TcxDBCheckBox
        Left = 187
        Top = 178
        DataBinding.DataField = 'SecondMeasureNeeded'
        DataBinding.DataSource = dsJobFieldMeasure
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
      end
      object ckReadyForSecondMeasure: TcxDBCheckBox
        Left = 187
        Top = 202
        DataBinding.DataField = 'ReadyForSecondMeasure'
        DataBinding.DataSource = dsJobFieldMeasure
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
      end
      object edtSecondScheduledMeasureDate: TcxDBDateEdit
        Left = 187
        Top = 225
        DataBinding.DataField = 'SecondScheduledMeasureDate'
        DataBinding.DataSource = dsJobFieldMeasure
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 121
      end
      object edtSecondMeasureCompletedDate: TcxDBDateEdit
        Left = 187
        Top = 254
        DataBinding.DataField = 'SecondMeasureCompletedDate'
        DataBinding.DataSource = dsJobFieldMeasure
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 121
      end
      object edtFinalFieldMeasure: TcxDBDateEdit
        Left = 187
        Top = 291
        DataBinding.DataField = 'FinalFieldMeasure'
        DataBinding.DataSource = dsJobInfo
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 121
      end
    end
    object pnlFollowUp: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1218
      Height = 338
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Follow-Up'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdFollowUps: TcxGrid
        Left = 1
        Top = 24
        Width = 1210
        Height = 307
        Align = alClient
        TabOrder = 0
        LookAndFeel.ScrollbarMode = sbmClassic
        object tvFollowUps: TcxGridDBTableView
          PopupMenu = pmClearContacts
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
          DataController.DataSource = dsFollowUp
          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvFollowUpsdatelogged
            end>
          Filtering.ColumnFilteredItemsList = True
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.IncSearch = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsSelection.HideFocusRectOnExit = False
          OptionsSelection.HideSelection = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          OptionsView.Indicator = True
          Styles.ContentOdd = dmDeliverySchedule.styOdd
          OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
          OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
          object tvFollowUpsAppID: TcxGridDBColumn
            DataBinding.FieldName = 'AppID'
            PropertiesClassName = 'TcxTextEditProperties'
            Visible = False
            VisibleForCustomization = False
          end
          object tvFollowUpsdatelogged: TcxGridDBColumn
            Caption = 'Logged In Date'
            DataBinding.FieldName = 'datelogged'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.ReadOnly = True
            Properties.ShowTime = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soDescending
            Width = 70
          end
          object tvFollowUpsuserlogged: TcxGridDBColumn
            Caption = 'Logged In By'
            DataBinding.FieldName = 'userlogged'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            HeaderAlignmentHorz = taCenter
            Width = 94
          end
          object tvFollowUpsTeamCombo: TcxGridDBColumn
            Caption = 'Team'
            DataBinding.FieldName = 'FollowUpSource'
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              'AM'
              'Cab'
              'APP'
              'CF'
              'SS'
              'FL'
              'DS'
              'WC')
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvFollowUpsTeamText: TcxGridDBColumn
            Caption = 'Team'
            DataBinding.FieldName = 'FollowUpSource'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Visible = False
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 65
          end
          object tvFollowUpscontact: TcxGridDBColumn
            DataBinding.FieldName = 'Contact'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 112
          end
          object tvFollowUpswhy: TcxGridDBColumn
            Caption = 'Why'
            DataBinding.FieldName = 'why'
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            Width = 561
          end
          object tvFollowUpsactiontaken: TcxGridDBColumn
            Caption = 'Contact Method'
            DataBinding.FieldName = 'ActionTaken'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownAutoSize = True
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'MethodOfContact'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsMethodOfContactJobs
            HeaderAlignmentHorz = taCenter
            Width = 197
          end
          object tvFollowUpschangeto: TcxGridDBColumn
            Caption = 'Follow-Up Date'
            DataBinding.FieldName = 'changeto'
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
  object ActionList1: TActionList
    Images = dmDeliverySchedule.imgButtons
    OnUpdate = ActionList1Update
    Left = 240
    Top = 8
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object datJobFieldMeasure: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    AfterOpen = datJobFieldMeasureAfterOpen
    BeforePost = datJobFieldMeasureBeforePost
    CommandText = 'SELECT *'#13#10'FROM JobFieldMeasures'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 1064
    Top = 512
  end
  object dsJobFieldMeasure: TDataSource
    DataSet = datJobFieldMeasure
    Left = 1096
    Top = 512
  end
  object datFollowUp: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datFollowUpBeforePost
    OnNewRecord = datFollowUpNewRecord
    CommandText = 
      'SELECT '#13#10#9' ID'#13#10#9',fielda'#13#10#9',JobID'#13#10#9',datelogged'#13#10#9',userlogged'#13#10#9',' +
      'chagefrom'#13#10#9',Contact'#13#10#9',why'#13#10#9',changeto'#13#10#9',wonum'#13#10#9',StatusID'#13#10#9',' +
      'Blank'#13#10#9',JobID_New'#13#10#9',ActionTaken'#13#10#9',FollowUpSource'#13#10#9',ProductTy' +
      'pe'#13#10'FROM ChangeLog'#13#10'WHERE JobID_New = :JobID'#13#10'ORDER BY datelogge' +
      'd DESC'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398913
      end>
    Left = 279
    Top = 327
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUp
    Left = 276
    Top = 386
  end
  object qryJobContacts: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH JobContacts (JobID,ID,First' +
      '_Name,Last_Name,Phone,Cell,Email,Name,Title,RoleType,Sort,Billin' +
      'gContact) AS'#13#10#9'(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9 +
      #9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name' +
      #13#10#9#9',LC.Title'#13#10#9#9','#39'Buyer'#39' AS RoleType'#13#10#9#9',2 AS Sort'#13#10#9#9',LC.Billi' +
      'ngContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts ' +
      'LC ON LC.ID = JD.Role_Buyer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Contractor'#39' AS RoleType'#13#10#9#9',1 AS Sort'#13#10#9#9',LC.BillingContact'#13 +
      #10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.I' +
      'D = JD.Role_Contractor'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELE' +
      'CT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',L' +
      'C.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'C' +
      'ustomerService'#39' AS RoleType'#13#10#9#9',7 AS Sort'#13#10#9#9',LC.BillingContact'#13 +
      #10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.I' +
      'D = JD.Role_CustomerService'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Designer'#39' AS RoleType'#13#10#9#9',5 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9 +
      'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID ' +
      '= JD.Role_Designer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13 +
      #10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Ph' +
      'one'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'JobSu' +
      'per'#39' AS RoleType'#13#10#9#9',6 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJo' +
      'bData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role' +
      '_JobSuper'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID' +
      #13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',L' +
      'C.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Other'#39' AS Role' +
      'Type'#13#10#9#9',8 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9 +
      'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Other'#13#10#9'WHE' +
      'RE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',' +
      'LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.E' +
      'mail'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner'#39' AS RoleType'#13#10#9#9',3 AS S' +
      'ort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN' +
      ' Leads_Contacts LC ON LC.ID = JD.Role_Owner'#13#10#9'WHERE JD.ID = @JOB' +
      'ID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10 +
      #9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Nam' +
      'e'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner 2'#39' AS RoleType'#13#10#9#9',4 AS Sort'#13#10#9#9',LC.Bi' +
      'llingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contac' +
      'ts LC ON LC.ID = JD.Role_Owner_2'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10'S' +
      'ELECT * '#13#10'FROM JobContacts '#13#10'ORDER BY Sort'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 398913
      end>
    Left = 464
    Top = 428
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 464
    Top = 492
  end
  object qryJobInfo: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',' +
      'JD.Sales_Initial AS SalesRep'#13#10#9',JD.PDSSalesRep'#13#10#9',JD.Job_Name'#13#10#9 +
      ',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Contractor'#13#10#9',JD.ContractorID'#13#10#9',JD.' +
      'ArchitectID'#13#10#9',JD.DesignerID'#13#10#9',JD.Job_Location'#13#10#9',JD.Site_Ready' +
      '_Date'#13#10#9',JD.Target_GrnFldr_Complete_DT'#13#10#9',JD.Customer_Expected_D' +
      'elivery'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Target_Finalized_Amo' +
      'unt'#13#10#9',JD.Target_Final_LF'#13#10#9',JD.JobStatus'#13#10#9',JD.RequestAppliance' +
      'Bid'#13#10#9',JD.NoApplianceBidReasonID'#13#10#9',JD.ReasonForNoApplianceBid'#13#10 +
      #9',JD.RequestCounterTopBid'#13#10#9',JD.NoCounterTopBidReasonID'#13#10#9',JD.Re' +
      'asonForNoCounterTopBid'#13#10#9',JD.RequestTileBid'#13#10#9',JD.NoTileBidReaso' +
      'nID'#13#10#9',JD.ReasonForNoTileBid'#13#10#9',JD.RequestFloorBid'#13#10#9',JD.NoFloor' +
      'BidReasonID'#13#10#9',JD.ReasonForNoFloorBid'#13#10#9',JD.RequestDesignBid'#13#10#9',' +
      'JD.NoDesignBidReasonID'#13#10#9',JD.ReasonForNoDesignBid'#13#10#9',JD.RequestW' +
      'indowBid'#13#10#9',JD.NoWindowBidReasonID'#13#10#9',JD.ReasonForNoWindowBid'#13#10#9 +
      ',JD.CabinetBudget'#13#10#9',JD.Deposit_Received'#13#10#9',JD.Deposit_Amount'#13#10#9 +
      ',JD.Sales_Amount'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Green_Folder_Complet' +
      'ed'#13#10#9',JD.JobFolderLink'#13#10#9',JD.PriceScheduleID'#13#10#9',JD.BillingContac' +
      'tID'#13#10#9',JD.AccountManagerID'#13#10#9',JD.Role_Contractor'#13#10#9',JD.ProjectID' +
      #13#10#9',JD.pd_pctPM'#13#10#9',ROUND(CAST(DATEDIFF(DD, GETDATE(),JD.Customer' +
      '_Expected_Delivery) AS FLOAT)/ 7,1,1) AS CustExpDelvWks '#13#10#9',CTL.' +
      'bidtype'#13#10#9',CTL.bidlogtype'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10 +
      #9',CTL.SuitePOBox'#13#10#9',CTL.CustomerJobStatus'#13#10#9',CTL.State'#13#10#9',CTL.Zi' +
      'p'#13#10#9',CTL.Comments'#13#10#9',CTL.LFbid'#13#10#9',CTL.bidsubmitted'#13#10#9',CTL.BidBy'#13 +
      #10#9',CTL.bidamount'#13#10#9',CTL.Closet_Bid'#13#10#9',CTL.Closet_Bid_Amount'#13#10#9',C' +
      'TL.loggedin'#13#10#9',CTL.LoggedInBy'#13#10#9',CTL.LeadCompleteBy'#13#10#9',CTL.LeadC' +
      'ompleteDate'#13#10#9',CTL.AccountManagerNotes'#13#10#9',CTL.bidresultdate'#13#10#9',C' +
      'TL.Number_Of_Units'#13#10#9',CTL.LFBid '#13#10#9',COALESCE(JD.Final_Field_Meas' +
      'ure,FM.SecondMeasureCompletedDate, FM.FirstMeasureCompletedDate)' +
      ' AS FinalFieldMeasure'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteam' +
      'log CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN JobFieldMeasures' +
      ' FM ON FM.JobID = JD.ID'#13#10'WHERE JD.ID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3989130000c
      end>
    Left = 106
    Top = 158
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 138
    Top = 154
  end
  object dsMethodOfContactJobs: TDataSource
    DataSet = qryMethodOfContactJobs
    Left = 760
    Top = 428
  end
  object qryMethodOfContactJobs: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM MethodOfContactJobs'#13#10
    Parameters = <>
    Left = 760
    Top = 372
  end
  object pmClearContacts: TPopupMenu
    Left = 872
    Top = 409
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object updJobRole: TADOCommand
    Connection = dmDeliverySchedule.dbMPCS
    Parameters = <>
    Left = 912
    Top = 407
  end
end
