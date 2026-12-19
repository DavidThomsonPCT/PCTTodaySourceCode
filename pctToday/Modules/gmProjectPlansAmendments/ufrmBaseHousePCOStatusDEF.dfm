object frmBaseHousePCOStatusDEF: TfrmBaseHousePCOStatusDEF
  Left = 0
  Top = 0
  Caption = 'Base House Contract PCO Status'
  ClientHeight = 806
  ClientWidth = 666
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
    Width = 666
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProjectPlansAmendments.ButtonImageList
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
      object btnAdmin: TToolButton
        Left = 94
        Top = 0
        Caption = 'Admin'
        ImageIndex = 13
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
    object cxLabel1: TcxLabel
      Left = 163
      Top = 13
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 190
    end
    object edtPlan: TcxDBTextEdit
      Left = 196
      Top = 12
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 94
    end
    object btnRooms: TcxButton
      Left = 568
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Rooms'
      TabOrder = 3
      OnClick = btnRoomsClick
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 666
    Height = 765
    Align = alClient
    TabOrder = 1
    object pnl: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 664
      Height = 192
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'PCO Category Instructions'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      DesignSize = (
        658
        186)
      object mNotes: TcxDBMemo
        Left = 14
        Top = 49
        Anchors = [akLeft, akTop, akRight, akBottom]
        DataBinding.DataField = 'ContractAddendumNotes'
        DataBinding.DataSource = dsPCOInfo
        Properties.ReadOnly = True
        Properties.ScrollBars = ssBoth
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Height = 128
        Width = 627
      end
      object cxLabel4: TcxLabel
        Left = 13
        Top = 24
        Caption = 'PCO Category Instructions'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 1
        AnchorX = 157
      end
    end
    object pnlPCOStatus: TJvCaptionPanel
      Left = 1
      Top = 313
      Width = 664
      Height = 216
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'PCO Status'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdChangeLog: TcxGrid
        Left = 1
        Top = 24
        Width = 656
        Height = 185
        Align = alClient
        TabOrder = 0
        object tvChangeLog: TcxGridDBTableView
          OnKeyDown = tvChangeLogKeyDown
          OnCanFocusRecord = tvChangeLogCanFocusRecord
          OnEditing = tvChangeLogEditing
          OnEditKeyDown = tvChangeLogEditKeyDown
          DataController.DataSource = dsChangeLog
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvChangeLogPCOStatusID
            end>
          NewItemRow.InfoText = 'Click here to add to change Status'
          NewItemRow.Visible = True
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
          OnColumnHeaderClick = tvChangeLogColumnHeaderClick
          OnCustomDrawColumnHeader = tvChangeLogCustomDrawColumnHeader
          object tvChangeLogID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvChangeLogFieldMeasureBooksID: TcxGridDBColumn
            Caption = 'Field Measure Books ID'
            DataBinding.FieldName = 'FieldMeasureBooksID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvChangeLogPCOStatusID: TcxGridDBColumn
            Caption = 'PCO Status'
            DataBinding.FieldName = 'PCOStatusID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsPCOStatus
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object tvChangeLogNotes: TcxGridDBColumn
            DataBinding.FieldName = 'Notes'
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            Width = 310
          end
          object tvChangeLogLoggedBy: TcxGridDBColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'LoggedBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvChangeLogLoggedDate: TcxGridDBColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'LoggedDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soDescending
            Width = 95
          end
        end
        object lvChangeLog: TcxGridLevel
          GridView = tvChangeLog
        end
      end
    end
    object pnlEdits: TJvCaptionPanel
      Left = 1
      Top = 529
      Width = 664
      Height = 235
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Edits'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object grdEdits: TcxGrid
        Left = 1
        Top = 24
        Width = 656
        Height = 204
        Align = alClient
        TabOrder = 0
        object tvEdits: TcxGridDBTableView
          OnKeyDown = tvChangeLogKeyDown
          OnCanFocusRecord = tvChangeLogCanFocusRecord
          OnEditing = tvEditsEditing
          OnEditKeyDown = tvChangeLogEditKeyDown
          DataController.DataSource = dsEdits
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
            end>
          NewItemRow.InfoText = 'Click here to add to Edit Details'
          NewItemRow.Visible = True
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
          OnColumnHeaderClick = tvChangeLogColumnHeaderClick
          OnCustomDrawColumnHeader = tvChangeLogCustomDrawColumnHeader
          object tvEditsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvEditsNotes: TcxGridDBColumn
            Caption = 'Edit Notes'
            DataBinding.FieldName = 'Notes'
            HeaderAlignmentHorz = taCenter
            Width = 437
          end
          object tvEditsApprovedLoggedBy: TcxGridDBColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'ApprovedLoggedBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvEditsApprovedLoggedDate: TcxGridDBColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'ApprovedLoggedDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvEditsCompletedLoggedBy: TcxGridDBColumn
            DataBinding.FieldName = 'CompletedLoggedBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvEditsCompletedLoggedDate: TcxGridDBColumn
            DataBinding.FieldName = 'CompletedLoggedDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
        end
        object lvEdits: TcxGridLevel
          GridView = tvEdits
        end
      end
    end
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 1
      Top = 193
      Width = 664
      Height = 120
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Base House Amendments'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      DesignSize = (
        658
        114)
      object cxLabel3: TcxLabel
        Left = 16
        Top = 40
        Caption = 'Base House Amount'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 128
      end
      object edtBaseHouseAmount: TcxDBCurrencyEdit
        Left = 134
        Top = 39
        DataBinding.DataField = 'BaseHouseAmount'
        DataBinding.DataSource = dsPlanInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object lblOCIP: TcxLabel
        Left = 9
        Top = 69
        Caption = 'OCIP Deduct Amount'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 128
      end
      object edtOCIPAmount: TcxDBCurrencyEdit
        Left = 134
        Top = 68
        DataBinding.DataField = 'OCIPAmount'
        DataBinding.DataSource = dsPlanInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 121
      end
      object cxButton1: TcxButton
        Left = 501
        Top = 24
        Width = 149
        Height = 25
        Anchors = [akTop, akRight]
        Caption = 'Cancel Base House'
        TabOrder = 6
        OnClick = cxButton1Click
      end
      object cxLabel5: TcxLabel
        Left = 502
        Top = 56
        Caption = 'Date'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 7
        AnchorX = 530
      end
      object cxLabel6: TcxLabel
        Left = 513
        Top = 85
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 9
        AnchorX = 530
      end
      object edtCancelledDate: TcxDBDateEdit
        Left = 535
        Top = 55
        Anchors = [akTop, akRight]
        DataBinding.DataField = 'CancelledDate'
        DataBinding.DataSource = dsPlanInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 115
      end
      object edtCancelledBy: TcxDBTextEdit
        Left = 535
        Top = 84
        Anchors = [akTop, akRight]
        DataBinding.DataField = 'CancelledBy'
        DataBinding.DataSource = dsPlanInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 115
      end
      object cxLabel2: TcxLabel
        Left = 272
        Top = 40
        Caption = 'Base House LF'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 352
      end
      object edtBaseHouseLF: TcxDBCurrencyEdit
        Left = 358
        Top = 39
        DataBinding.DataField = 'BaseHouseLF'
        DataBinding.DataSource = dsPlanInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 83
      end
    end
  end
  object datPlanInfo: TFDQuery
    AfterOpen = datPlanInfoAfterOpen
    BeforePost = datPlanInfoBeforePost
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT'
      #9'PPA.ID'
      #9',PPA.ProjectID'
      #9',PPA.PlanID'
      #9',PPA.Addendum'
      #9',PPA.BaseHouseAmount'
      #9',PPA.BaseHouseLF'
      #9',PPA.OCIPAmount'
      #9',PPA.Notes'
      ' '#9',PPA.CancelledDate'
      #9',PPA.CancelledBy'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PP.SortOrder'
      'FROM ProjectPlansContractAddendum PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      'WHERE PPA.ProjectID = :ProjectID'
      #9'AND PPA.PlanID = :PlanID'
      #9'AND PPA.ContractAddendumID = :ContractAddendumID'
      ' ')
    Left = 296
    Top = 169
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPlanInfo: TDataSource
    DataSet = datPlanInfo
    Left = 376
    Top = 169
  end
  object qryRooms: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT PR.*'
      #9',T.Description AS RoomType'
      #9',L.Description AS Location'#9
      
        #9',(SELECT COUNT(*) FROM CompanyOptions.dbo.ProjectOptionsRooms W' +
        'HERE PlanRoomID = PR.ID) AS AssignedOptions'
      #9',PRJR.Description AS ProjectRoomName'
      'FROM mpcs.dbo.PlanRooms PR'
      
        #9'LEFT OUTER JOIN mpcs.dbo.PlanRoomTypes T ON T.ID = PR.RoomTypeI' +
        'D'
      
        #9'LEFT OUTER JOIN mpcs.dbo.PlanRoomLocations L ON L.ID = RoomLoca' +
        'tionID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.ProjectRooms PRJR ON PRJR.ID' +
        ' = PR.ProjectRoomID'
      'WHERE PR.PlanID = :PlanID'
      #9'AND PR.ContractAddendumID = :ContractAddendumID')
    Left = 128
    Top = 504
    ParamData = <
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsRooms: TDataSource
    DataSet = qryRooms
    Left = 168
    Top = 504
  end
  object alPlan: TActionList
    Images = dmProjectPlansAmendments.ButtonImageList
    OnUpdate = alPlanUpdate
    Left = 336
    Top = 16
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object qryAllowProjectSetup: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID'
      #9',ISNULL(AllowProjectSetup,0) As AllowProjectSetup'
      'FROM gasBinder.dbo.Users'
      'WHERE UserID = :UserID')
    Left = 96
    Top = 445
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = 'DavidT'
      end>
  end
  object qryShowOCIP: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(OCIPRequired,0) AS OCIPRequired'
      'FROM mpcs.dbo.ProductProjects'
      'WHERE ID = :ProjectID')
    Left = 312
    Top = 521
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object datChangeLog: TFDQuery
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ProjectPlansContractAddendum'
      'WHERE PlansContractAddendumID = :PlansContractAddendumID')
    Left = 232
    Top = 446
    ParamData = <
      item
        Name = 'PLANSCONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 264
    Top = 446
  end
  object qryPCOStatus: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM PCOProjectStatus'
      '')
    Left = 152
    Top = 128
  end
  object dsPCOStatus: TDataSource
    DataSet = qryPCOStatus
    Left = 184
    Top = 128
  end
  object updProjectPlansContractAddendum: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'UPDATE ProjectPlansContractAddendum '
      #9'SET PCOStatusID = :PCOStatusID '
      'WHERE ID = :PlansContractAddendumID')
    ParamData = <
      item
        Name = 'PCOSTATUSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANSCONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 368
    Top = 110
  end
  object datEdits: TFDQuery
    OnNewRecord = datEditsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ContractAddendumPlanEdits'
      'WHERE PlansContractAddendumID = :PlansContractAddendumID')
    Left = 408
    Top = 678
    ParamData = <
      item
        Name = 'PLANSCONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsEdits: TDataSource
    DataSet = datEdits
    Left = 440
    Top = 678
  end
  object qryPCOInfo: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT ProjectID'
      #9',PCOID'
      #9',ContractAddendumNotes'
      'FROM PCOProjectStakeHolders '
      'WHERE ContractAddendumID = :ContractAddendumID')
    Left = 529
    Top = 122
    ParamData = <
      item
        Name = 'CONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPCOInfo: TDataSource
    DataSet = qryPCOInfo
    Left = 528
    Top = 168
  end
end
