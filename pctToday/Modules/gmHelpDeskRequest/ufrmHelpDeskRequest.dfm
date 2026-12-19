inherited frmHelpDeskRequest: TfrmHelpDeskRequest
  Left = 1008
  Top = 293
  Caption = 'Help Desk Request Form'
  ClientHeight = 435
  ClientWidth = 646
  Color = clBtnFace
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 664
  ExplicitHeight = 476
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 415
    Width = 646
    Height = 20
    Color = clSkyBlue
    ExplicitTop = 415
    ExplicitWidth = 646
    ExplicitHeight = 20
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 646
    Height = 41
    Align = alTop
    TabOrder = 1
    DesignSize = (
      646
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 141
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      GradientEndColor = clWhite
      GradientStartColor = clSkyBlue
      HotTrackColor = clSkyBlue
      Images = dmHelpDeskRequest.imgList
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
      object ToolButton5: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 16
        Style = tbsSeparator
      end
      object btnDeviceReq: TToolButton
        Left = 94
        Top = 0
        Hint = 'Device Request'
        Caption = 'Device Request'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDeviceReqClick
      end
      object ToolButton7: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 17
        Style = tbsSeparator
      end
    end
    object btnNewHire: TButton
      Left = 288
      Top = 7
      Width = 90
      Height = 25
      Hint = 'New Hire IT Request'
      Caption = 'New Hire'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      Visible = False
      OnClick = btnNewHireClick
    end
    object btnMove: TButton
      Left = 176
      Top = 7
      Width = 90
      Height = 25
      Hint = 'Move Employee'
      Caption = 'Move Request'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnMoveClick
    end
    object btnAlerts: TButton
      Left = 544
      Top = 10
      Width = 75
      Height = 25
      Hint = 'System Crash Alerts to Helpdesk'
      Anchors = [akTop, akRight]
      Caption = 'Alerts'
      TabOrder = 3
      OnClick = btnAlertsClick
    end
  end
  object cxPageControl1: TcxPageControl [2]
    Left = 0
    Top = 41
    Width = 646
    Height = 374
    Align = alClient
    TabOrder = 2
    Properties.ActivePage = tsRequests
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 370
    ClientRectLeft = 4
    ClientRectRight = 642
    ClientRectTop = 24
    object tsRequests: TcxTabSheet
      Caption = 'Request'
      ImageIndex = 0
      object pnlRequests: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 638
        Height = 346
        Align = alClient
        Buttons = []
        Caption = 'Stage 1 - Requests'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Color = clSkyBlue
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        DesignSize = (
          632
          340)
        object GroupBox1: TGroupBox
          Left = 2
          Top = 22
          Width = 622
          Height = 319
          Anchors = [akLeft, akTop, akRight, akBottom]
          Caption = 'Request Information'
          Color = clSkyBlue
          ParentBackground = False
          ParentColor = False
          TabOrder = 0
          object lblRequestedBy: TLabel
            Left = 24
            Top = 22
            Width = 67
            Height = 13
            Caption = 'Requested By'
          end
          object Label1: TLabel
            Left = 310
            Top = 22
            Width = 66
            Height = 13
            Caption = 'Request Date'
          end
          object Label3: TLabel
            Left = 38
            Top = 77
            Width = 53
            Height = 13
            Caption = 'Description'
          end
          object Label2: TLabel
            Left = 335
            Top = 50
            Width = 40
            Height = 13
            Caption = 'Severity'
          end
          object Label4: TLabel
            Left = 11
            Top = 225
            Width = 80
            Height = 13
            Alignment = taRightJustify
            Caption = 'File Attachments'
            Transparent = False
          end
          object Label5: TLabel
            Left = 38
            Top = 50
            Width = 53
            Height = 13
            Caption = 'Issue Type'
          end
          object memDescription: TcxDBMemo
            Left = 97
            Top = 74
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsHelpDesk
            Properties.ScrollBars = ssVertical
            Properties.OnChange = memDescriptionPropertiesChange
            Style.Color = clCream
            TabOrder = 4
            Height = 117
            Width = 483
          end
          object lbFileList: TListBox
            Left = 97
            Top = 224
            Width = 483
            Height = 88
            ItemHeight = 13
            TabOrder = 7
          end
          object btnRFAadd: TBitBtn
            Left = 466
            Top = 203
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
            TabOrder = 5
            OnClick = btnRFAaddClick
          end
          object btnRFAremove: TBitBtn
            Left = 524
            Top = 203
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
            TabOrder = 6
            OnClick = btnRFAremoveClick
          end
          object cbRequestedBy: TcxDBLookupComboBox
            Left = 97
            Top = 19
            DataBinding.DataField = 'RequestedBy'
            DataBinding.DataSource = dsHelpDesk
            Properties.Alignment.Horz = taCenter
            Properties.KeyFieldNames = 'FullName'
            Properties.ListColumns = <
              item
                FieldName = 'FullName'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsRequestBy
            TabOrder = 0
            Width = 200
          end
          object cbRating: TcxDBLookupComboBox
            Left = 382
            Top = 47
            DataBinding.DataField = 'Rating'
            DataBinding.DataSource = dsHelpDesk
            Properties.Alignment.Horz = taCenter
            Properties.KeyFieldNames = 'Rating'
            Properties.ListColumns = <
              item
                FieldName = 'Rating'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsRating
            TabOrder = 3
            Width = 198
          end
          object edtRequestDate: TcxDBDateEdit
            Left = 382
            Top = 19
            DataBinding.DataField = 'RequestedDate'
            DataBinding.DataSource = dsHelpDesk
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            StyleDisabled.BorderColor = clBtnShadow
            StyleDisabled.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 198
          end
          object cbIssueTypeID: TcxDBLookupComboBox
            Left = 97
            Top = 47
            DataBinding.DataField = 'IssueTypeID'
            DataBinding.DataSource = dsHelpDesk
            Properties.Alignment.Horz = taCenter
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'IssueType'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsIssueTypes
            TabOrder = 2
            Width = 200
          end
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = 'History'
      ImageIndex = 1
      object pnlHistory: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 638
        Height = 346
        Align = alClient
        Buttons = []
        Caption = 'Help Desk Ticket History'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Color = clSkyBlue
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object grdHistory: TcxGrid
          Left = 1
          Top = 63
          Width = 630
          Height = 276
          Align = alClient
          TabOrder = 0
          LookAndFeel.SkinName = 'MoneyTwins'
          object tvHistory: TcxGridDBTableView
            OnEditing = tvHistoryEditing
            DataController.DataSource = dsHistory
            DataController.KeyFieldNames = 'ID'
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Kind = skCount
                Position = spFooter
                Column = tvHistoryRequestedDate
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Kind = skCount
                Column = tvHistoryRequestedDate
              end>
            Filtering.ColumnFilteredItemsList = True
            OptionsBehavior.IncSearch = True
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsData.Inserting = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupFooters = gfAlwaysVisible
            OptionsView.HeaderAutoHeight = True
            OptionsView.Indicator = True
            Styles.ContentEven = dmHelpDeskRequest.styOddRow
            object tvHistoryID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object tvHistoryRequestedBy: TcxGridDBColumn
              Caption = 'Requested By'
              DataBinding.FieldName = 'RequestedBy'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object tvHistoryRequestedDate: TcxGridDBColumn
              Caption = 'Requested Date'
              DataBinding.FieldName = 'RequestedDate'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object tvHistoryDescription: TcxGridDBColumn
              DataBinding.FieldName = 'Description'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 316
            end
            object tvHistoryType: TcxGridDBColumn
              Caption = 'Main Category'
              DataBinding.FieldName = 'Type'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object tvHistoryCategory: TcxGridDBColumn
              Caption = 'Sub Category'
              DataBinding.FieldName = 'Category'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object tvHistoryRating: TcxGridDBColumn
              Caption = 'Level'
              DataBinding.FieldName = 'Rating'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object tvHistoryLinkToFiles: TcxGridDBColumn
              Caption = 'Files'
              DataBinding.FieldName = 'LinkToFiles'
              PropertiesClassName = 'TcxHyperLinkEditProperties'
              Properties.SingleClick = True
              Properties.Prefix = ''
              OnGetDisplayText = tvHistoryLinkToFilesGetDisplayText
              HeaderAlignmentHorz = taCenter
              Width = 159
            end
            object tvHistoryAssignedTo: TcxGridDBColumn
              Caption = 'Assigned To'
              DataBinding.FieldName = 'AssignedTo'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object tvHistoryCloseDate: TcxGridDBColumn
              Caption = 'Close Date'
              DataBinding.FieldName = 'CloseDate'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object tvHistoryClosedBy: TcxGridDBColumn
              Caption = 'Closed By'
              DataBinding.FieldName = 'ClosedBy'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object tvHistoryResolution: TcxGridDBColumn
              DataBinding.FieldName = 'Resolution'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 200
            end
            object tvHistoryStage: TcxGridDBColumn
              Caption = 'Stage'
              DataBinding.FieldName = 'NewStage'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              GroupIndex = 0
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object tvHistoryProcessedDate: TcxGridDBColumn
              Caption = 'Processed Date'
              DataBinding.FieldName = 'ProcessedDate'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object tvHistoryProcessedBy: TcxGridDBColumn
              Caption = 'Processed By'
              DataBinding.FieldName = 'ProcessedBy'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
          end
          object lvHistory: TcxGridLevel
            GridView = tvHistory
          end
        end
        object ToolBar2: TToolBar
          Left = 1
          Top = 24
          Width = 630
          Height = 39
          ButtonHeight = 39
          ButtonWidth = 39
          Caption = 'ToolBar1'
          Color = clBtnFace
          DrawingStyle = dsGradient
          GradientEndColor = clWhite
          GradientStartColor = clSkyBlue
          HotTrackColor = clSkyBlue
          Images = dmHelpDeskRequest.imgList
          ParentColor = False
          TabOrder = 1
          Transparent = False
          object ToolButton3: TToolButton
            Left = 0
            Top = 0
            Width = 8
            Caption = 'ToolButton1'
            Style = tbsSeparator
          end
          object PCTCollapseAll1: TPCTCollapseAll
            Left = 8
            Top = 0
            Hint = 'Collapse All Groups'
            Caption = 'PCTCollapseAll1'
            ImageIndex = 7
            ParentShowHint = False
            ShowHint = True
            GridLink = grdHistory
          end
          object PCTExpandAll1: TPCTExpandAll
            Left = 47
            Top = 0
            Hint = 'Expand All Groups'
            Caption = 'PCTExpandAll1'
            ImageIndex = 8
            ParentShowHint = False
            ShowHint = True
            GridLink = grdHistory
          end
          object ToolButton4: TToolButton
            Left = 86
            Top = 0
            Width = 8
            Caption = 'ToolButton4'
            ImageIndex = 0
            Style = tbsSeparator
          end
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 434
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 494
    Top = 10
  end
  inherited tmrCheckUpdate: TTimer
    Left = 404
    Top = 10
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 524
    Top = 10
  end
  object JvOpenDialog1: TJvOpenDialog
    Filter = 'All Files|*.*'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Height = 447
    Width = 563
    Left = 464
    Top = 10
  end
  object dsHelpDesk: TDataSource
    DataSet = datHelpdesk
    Left = 93
    Top = 183
  end
  object dsHistory: TDataSource
    DataSet = qryHistory
    Left = 190
    Top = 335
  end
  object ActionList1: TActionList
    Images = dmHelpDeskRequest.imgList
    OnUpdate = ActionList1Update
    Left = 285
    Top = 178
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object dsRequestBy: TDataSource
    DataSet = qryRequestBy
    Left = 188
    Top = 278
  end
  object dsRating: TDataSource
    DataSet = qryRating
    Left = 189
    Top = 207
  end
  object dxSpellChecker1: TdxSpellChecker
    AutoCorrectOptions.Active = True
    AutoLoadDictionaries = True
    CheckAsYouTypeOptions.Active = True
    DictionaryItems = <
      item
        DictionaryTypeClassName = 'TdxHunspellDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\en_US.dic'
        DictionaryType.GrammarPath = '..\Dictionary\en_US.aff'
        DictionaryType.Language = 1033
      end
      item
        DictionaryTypeClassName = 'TdxUserSpellCheckerDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\User.dic'
      end>
    UseThreadedLoad = True
    Left = 313
    Top = 178
  end
  object dsIssueTypes: TDataSource
    DataSet = qryIssueTypes
    Left = 552
    Top = 232
  end
  object datHelpdesk: TFDQuery
    BeforePost = datHelpdeskBeforePost
    AfterPost = datHelpdeskAfterPost
    OnNewRecord = datHelpdeskNewRecord
    Connection = dmHelpDeskRequest.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM Helpdesk'
      'WHERE ID = 0')
    Left = 62
    Top = 183
  end
  object qryFullName: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT FullName, ISNULL(AllowHelpDesk,0) AS AllowHelpdesk'
      'FROM gasBinder.dbo.Users '
      'WHERE UserID = :UserID AND Status = '#39'ENABLED'#39)
    Left = 358
    Top = 271
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryIssueTypes: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM IssueTypes')
    Left = 558
    Top = 175
  end
  object qryRating: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT Rating'
      'FROM HelpDesk'
      'WHERE LEN(ISNULL(Rating,'#39#39')) > 0'
      'ORDER BY Rating')
    Left = 158
    Top = 207
  end
  object qryRequestBy: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'E.ID'
      #9',E.FullName'
      #9',E.FirstName'
      #9',E.LastName'
      #9',E.DepartmentID'
      #9',E.MainDepartmentID'
      'FROM HR.dbo.Employees E'
      'WHERE E.StatusID = 1 '
      'ORDER BY E.FullName')
    Left = 158
    Top = 279
  end
  object qryHistory: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Helpdesk'
      'WHERE RequestedBy = :RequestedBy')
    Left = 158
    Top = 335
    ParamData = <
      item
        Name = 'REQUESTEDBY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object updLinkToFiles: TFDCommand
    Connection = dmHelpDeskRequest.conMPCS
    CommandText.Strings = (
      'DECLARE @HELPDESKID INT = :HelpdeskID'
      'DECLARE @LINK VARCHAR(250) = :Link'
      ''
      'UPDATE HelpDesk SET LinkToFiles = @LINK '
      'WHERE ID = @HELPDESKID'
      '')
    ParamData = <
      item
        Name = 'HELPDESKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LINK'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 502
    Top = 327
  end
  object spSendSQLEmail: TFDStoredProc
    Connection = dmHelpDeskRequest.conMPCS
    StoredProcName = 'mpcs.dbo.spSendSQLEmail'
    Left = 346
    Top = 337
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
end
