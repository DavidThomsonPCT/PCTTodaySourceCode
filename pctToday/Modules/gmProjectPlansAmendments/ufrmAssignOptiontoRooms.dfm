object frmAssignOptiontoRooms: TfrmAssignOptiontoRooms
  Left = 0
  Top = 0
  Caption = 'Assign Options to Rooms'
  ClientHeight = 794
  ClientWidth = 1596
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
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 673
    Height = 753
    Align = alLeft
    AutoDrag = False
    Buttons = []
    Caption = 'Plan / Addendum /Room Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 3
      Top = 65
      Width = 42
      Height = 15
      Alignment = taRightJustify
      Caption = 'Room #'
      FocusControl = edtRoomNumber
    end
    object Label2: TLabel
      Left = 143
      Top = 65
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Type'
    end
    object Label3: TLabel
      Left = 343
      Top = 65
      Width = 46
      Height = 15
      Alignment = taRightJustify
      Caption = 'Location'
    end
    object Label4: TLabel
      Left = 13
      Top = 94
      Width = 32
      Height = 15
      Alignment = taRightJustify
      Caption = 'Name'
      FocusControl = edtRoomName
    end
    object Label5: TLabel
      Left = 14
      Top = 123
      Width = 31
      Height = 15
      Alignment = taRightJustify
      Caption = 'Notes'
    end
    object Bevel1: TBevel
      Left = 6
      Top = 51
      Width = 652
      Height = 4
    end
    object edtPlan: TcxDBTextEdit
      Left = 51
      Top = 23
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 71
    end
    object cxLabel1: TcxLabel
      Left = 18
      Top = 24
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 45
    end
    object cxLabel2: TcxLabel
      Left = 131
      Top = 24
      Caption = 'Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 167
    end
    object edtPlanName: TcxDBTextEdit
      Left = 173
      Top = 23
      DataBinding.DataField = 'PlanName'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 140
    end
    object cxLabel3: TcxLabel
      Left = 325
      Top = 24
      Caption = 'Addendum'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 389
    end
    object edtAddendum: TcxDBTextEdit
      Left = 395
      Top = 23
      DataBinding.DataField = 'Addendum'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 47
    end
    object edtRoomNumber: TcxDBTextEdit
      Left = 51
      Top = 62
      DataBinding.DataField = 'RoomNumber'
      DataBinding.DataSource = dsRoomInfo
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 71
    end
    object edtRoomType: TcxDBTextEdit
      Left = 173
      Top = 62
      DataBinding.DataField = 'RoomType'
      DataBinding.DataSource = dsRoomInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 140
    end
    object cxLabel4: TcxLabel
      Left = 553
      Top = 63
      Caption = 'Base'
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      AnchorX = 567
    end
    object edtBase: TcxDBCurrencyEdit
      Left = 587
      Top = 62
      DataBinding.DataField = 'Base'
      DataBinding.DataSource = dsRoomInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 65
    end
    object cxLabel5: TcxLabel
      Left = 545
      Top = 89
      Caption = 'Upper'
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      AnchorX = 563
    end
    object edtLocation: TcxDBTextEdit
      Left = 395
      Top = 62
      DataBinding.DataField = 'Location'
      DataBinding.DataSource = dsRoomInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 140
    end
    object edtRoomName: TcxDBTextEdit
      Left = 51
      Top = 91
      DataBinding.DataField = 'RoomName'
      DataBinding.DataSource = dsRoomInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 262
    end
    object mNotes: TcxDBMemo
      Left = 51
      Top = 120
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsRoomInfo
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 13
      Height = 97
      Width = 484
    end
    object edtFullHeight: TcxDBCurrencyEdit
      Left = 587
      Top = 114
      DataBinding.DataField = 'FullHeight'
      DataBinding.DataSource = dsRoomInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 65
    end
    object cxLabel6: TcxLabel
      Left = 542
      Top = 115
      Caption = 'Full Ht'
      Properties.Alignment.Horz = taCenter
      TabOrder = 15
      AnchorX = 562
    end
    object edtIsland: TcxDBCurrencyEdit
      Left = 587
      Top = 141
      DataBinding.DataField = 'Island'
      DataBinding.DataSource = dsRoomInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 65
    end
    object cxLabel7: TcxLabel
      Left = 546
      Top = 142
      Caption = 'Island'
      Properties.Alignment.Horz = taCenter
      TabOrder = 17
      AnchorX = 564
    end
    object edtUpper: TcxDBCurrencyEdit
      Left = 587
      Top = 88
      DataBinding.DataField = 'Upper'
      DataBinding.DataSource = dsRoomInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 65
    end
    object edtPeninsula: TcxDBCurrencyEdit
      Left = 587
      Top = 167
      DataBinding.DataField = 'Peninsula'
      DataBinding.DataSource = dsRoomInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 65
    end
    object cxLabel8: TcxLabel
      Left = 547
      Top = 168
      Caption = 'Penin'
      Properties.Alignment.Horz = taCenter
      TabOrder = 20
      AnchorX = 564
    end
    object cxLabel9: TcxLabel
      Left = 552
      Top = 195
      Caption = 'Misc'
      Properties.Alignment.Horz = taCenter
      TabOrder = 21
      AnchorX = 567
    end
    object edtMisc: TcxDBCurrencyEdit
      Left = 587
      Top = 194
      DataBinding.DataField = 'Misc'
      DataBinding.DataSource = dsRoomInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 22
      Width = 65
    end
    object iImage: TcxDBImage
      Left = 13
      Top = 233
      Hint = 'Double click to Add / Edit'
      DataBinding.DataField = 'Image'
      DataBinding.DataSource = dsRoomInfo
      ShowHint = True
      TabOrder = 23
      Height = 450
      Width = 639
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 673
    Top = 41
    Width = 462
    Height = 753
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Assigned Project Options'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdAssigned: TcxGrid
      Left = 1
      Top = 65
      Width = 454
      Height = 681
      Align = alClient
      TabOrder = 0
      object tvAssigned: TcxGridDBTableView
        OnDragDrop = tvAssignedDragDrop
        OnDragOver = tvAssignedDragOver
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvAssignedEditing
        DataController.DataSource = dsAssigned
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ProjectOptionID;PlanRoomID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvAssignedOptionCode
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvAssignedOptionCode
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
        object tvAssignedProjectOptionID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectOptionID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAssignedPlanRoomID: TcxGridDBColumn
          DataBinding.FieldName = 'PlanRoomID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAssignedOptionCode: TcxGridDBColumn
          Caption = 'Option Code'
          DataBinding.FieldName = 'OptionCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvAssignedMainCategory: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'MainCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 157
        end
        object tvAssignedColumn1: TcxGridDBColumn
          Caption = 'Option Description'
          DataBinding.FieldName = 'OptionDescription'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
      end
      object lvAssigned: TcxGridLevel
        GridView = tvAssigned
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 24
      Width = 454
      Height = 41
      Align = alTop
      TabOrder = 1
      object ToolBar2: TToolBar
        Left = 1
        Top = 1
        Width = 180
        Height = 39
        Align = alLeft
        ButtonHeight = 38
        ButtonWidth = 39
        Caption = 'ToolBar1'
        DrawingStyle = dsGradient
        Images = dmProjectTimeline.ButtonImageList
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        object ToolButton2: TToolButton
          Left = 0
          Top = 0
          Width = 8
          Caption = 'Separator1'
          Style = tbsSeparator
        end
        object PCTRefreshButton1: TPCTRefreshButton
          Left = 8
          Top = 0
          Hint = 'Refresh Grid'
          Caption = 'PCTRefreshButton1'
          ImageIndex = 3
          ParentShowHint = False
          ShowHint = True
          GridLink = grdAssigned
        end
        object PCTResetGrid1: TPCTResetGrid
          Left = 47
          Top = 0
          Hint = 'Reset Grid to Default View'
          Caption = 'PCTResetGrid1'
          ImageIndex = 4
          ParentShowHint = False
          ShowHint = True
          GridLink = grdAssigned
        end
        object ToolButton5: TToolButton
          Left = 86
          Top = 0
          Width = 8
          Caption = 'ToolButton1'
          ImageIndex = 2
          Style = tbsSeparator
        end
        object PCTCollapseAll1: TPCTCollapseAll
          Left = 94
          Top = 0
          Hint = 'Collapse All Groups'
          Caption = 'PCTCollapseAll1'
          ImageIndex = 6
          ParentShowHint = False
          ShowHint = True
          GridLink = grdAssigned
        end
        object PCTExpandAll1: TPCTExpandAll
          Left = 133
          Top = 0
          Hint = 'Expand All Groups'
          Caption = 'PCTExpandAll1'
          ImageIndex = 5
          ParentShowHint = False
          ShowHint = True
          GridLink = grdAssigned
        end
        object ToolButton7: TToolButton
          Left = 172
          Top = 0
          Width = 8
          Caption = 'ToolButton7'
          ImageIndex = 6
          Style = tbsSeparator
        end
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 1135
    Top = 41
    Width = 461
    Height = 753
    Align = alRight
    AutoDrag = False
    Buttons = []
    Caption = 'Available Project Options'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdAvailable: TcxGrid
      Left = 1
      Top = 65
      Width = 453
      Height = 681
      Align = alClient
      TabOrder = 0
      object tvAvailable: TcxGridDBTableView
        DragMode = dmAutomatic
        OnMouseDown = tvAvailableMouseDown
        OnStartDrag = tvAvailableStartDrag
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsAvailable
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvAvailableOptionCode
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvAvailableOptionCode
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
        object tvAvailableID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAvailableOptionCode: TcxGridDBColumn
          Caption = 'Option Code'
          DataBinding.FieldName = 'OptionCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvAvailableProjectOptionDescription: TcxGridDBColumn
          Caption = 'Option Description'
          DataBinding.FieldName = 'ProjectOptionDescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object tvAvailableGeneralCategoryID: TcxGridDBColumn
          DataBinding.FieldName = 'GeneralCategoryID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAvailableGeneralCategory: TcxGridDBColumn
          Caption = 'General Category'
          DataBinding.FieldName = 'GeneralCategory'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 169
        end
        object tvAvailableMainCategoryID: TcxGridDBColumn
          DataBinding.FieldName = 'MainCategoryID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAvailableMainCategory: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'MainCategory'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 103
        end
        object tvAvailableMainCategorySort: TcxGridDBColumn
          Caption = 'Main Category Sort'
          DataBinding.FieldName = 'MainCategorySort'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAvailableOptionsSubCategoryID: TcxGridDBColumn
          DataBinding.FieldName = 'OptionsSubCategoryID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAvailableSubCategory: TcxGridDBColumn
          Caption = 'Sub Category'
          DataBinding.FieldName = 'SubCategory'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvAvailable: TcxGridLevel
        GridView = tvAvailable
      end
    end
    object Panel2: TPanel
      Left = 1
      Top = 24
      Width = 453
      Height = 41
      Align = alTop
      TabOrder = 1
      object ToolBar3: TToolBar
        Left = 1
        Top = 1
        Width = 180
        Height = 39
        Align = alLeft
        AutoSize = True
        ButtonHeight = 38
        ButtonWidth = 39
        Caption = 'ToolBar1'
        DrawingStyle = dsGradient
        Images = dmProjectTimeline.ButtonImageList
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        object ToolButton3: TToolButton
          Left = 0
          Top = 0
          Width = 8
          Caption = 'Separator1'
          Style = tbsSeparator
        end
        object PCTRefreshButton2: TPCTRefreshButton
          Left = 8
          Top = 0
          Hint = 'Refresh Grid'
          Caption = 'PCTRefreshButton1'
          ImageIndex = 3
          ParentShowHint = False
          ShowHint = True
          GridLink = grdAvailable
        end
        object PCTResetGrid2: TPCTResetGrid
          Left = 47
          Top = 0
          Hint = 'Reset Grid to Default View'
          Caption = 'PCTResetGrid1'
          ImageIndex = 4
          ParentShowHint = False
          ShowHint = True
          GridLink = grdAvailable
        end
        object ToolButton4: TToolButton
          Left = 86
          Top = 0
          Width = 8
          Caption = 'ToolButton1'
          ImageIndex = 2
          Style = tbsSeparator
        end
        object PCTCollapseAll2: TPCTCollapseAll
          Left = 94
          Top = 0
          Hint = 'Collapse All Groups'
          Caption = 'PCTCollapseAll1'
          ImageIndex = 6
          ParentShowHint = False
          ShowHint = True
          GridLink = grdAvailable
        end
        object PCTExpandAll2: TPCTExpandAll
          Left = 133
          Top = 0
          Hint = 'Expand All Groups'
          Caption = 'PCTExpandAll1'
          ImageIndex = 5
          ParentShowHint = False
          ShowHint = True
          GridLink = grdAvailable
        end
        object ToolButton6: TToolButton
          Left = 172
          Top = 0
          Width = 8
          Caption = 'ToolButton6'
          ImageIndex = 6
          Style = tbsSeparator
        end
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1596
    Height = 41
    Align = alTop
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 179
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProjectTimeline.ButtonImageList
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
    end
  end
  object qryPlanInfo: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'PPA.ID'
      #9',PPA.ProjectID'
      #9',PPA.PlanID'
      #9',PPA.Addendum'
      #9',PPA.BaseHouseAmount'
      #9',PPA.Notes'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PP.SortOrder'
      'FROM ProjectPlansContractAddendum PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      'WHERE PPA.ProjectID = :ProjectID'
      #9'AND PPA.PlanID = :PlanID'
      #9'AND PPA.ContractAddendumID = :ContractAddendumID')
    Left = 432
    Top = 9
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
    DataSet = qryPlanInfo
    Left = 464
    Top = 9
  end
  object qryRoomInfo: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PR.ID'
      #9',PR.PlanID'
      #9',PR.ContractAddendumID'
      #9',PR.RoomNumber'
      #9',PR.RoomName'
      #9',PR.RoomTypeID'
      #9',PR.RoomLocationID'
      #9',PR.Notes'
      #9',PR.Base'
      #9',PR.Upper'
      #9',PR.FullHeight'
      #9',PR.Island'
      #9',PR.Peninsula'
      #9',PR.Misc'
      #9',PR.Image'
      #9',T.Description AS RoomType'
      #9',L.Description AS Location'
      'FROM PlanRooms PR'
      #9'LEFT OUTER JOIN PlanRoomTypes T ON T.ID = PR.RoomTypeID'
      #9'LEFt OUTER JOIN PlanRoomLocations L ON L.ID = PR.RoomLocationID'
      'WHERE PR.ID = :RoomID')
    Left = 496
    Top = 8
    ParamData = <
      item
        Name = 'ROOMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsRoomInfo: TDataSource
    DataSet = qryRoomInfo
    Left = 528
    Top = 8
  end
  object alDB: TActionList
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 272
    Top = 196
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
  object datAssigned: TFDQuery
    OnNewRecord = datAssignedNewRecord
    CachedUpdates = True
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.ProjectOptionsRooms'
      'WHERE PlanRoomID = :PlanRoomID')
    Left = 736
    Top = 169
    ParamData = <
      item
        Name = 'PLANROOMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datAssignedProjectOptionID: TIntegerField
      FieldName = 'ProjectOptionID'
      Origin = 'ProjectOptionID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object datAssignedPlanRoomID: TIntegerField
      FieldName = 'PlanRoomID'
      Origin = 'PlanRoomID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object datAssignedOptionCode: TStringField
      FieldKind = fkLookup
      FieldName = 'OptionCode'
      LookupDataSet = qryProjectOptions
      LookupKeyFields = 'ID'
      LookupResultField = 'OptionCode'
      KeyFields = 'ProjectOptionID'
      Size = 50
      Lookup = True
    end
    object datAssignedMainCategory: TStringField
      FieldKind = fkLookup
      FieldName = 'MainCategory'
      LookupDataSet = qryProjectOptions
      LookupKeyFields = 'ID'
      LookupResultField = 'MainCategory'
      KeyFields = 'ProjectOptionID'
      Size = 150
      Lookup = True
    end
    object datAssignedOptionDescription: TStringField
      FieldKind = fkLookup
      FieldName = 'OptionDescription'
      LookupDataSet = qryProjectOptions
      LookupKeyFields = 'ID'
      LookupResultField = 'ProjectOptionDescription'
      KeyFields = 'ProjectOptionID'
      Size = 500
      Lookup = True
    end
  end
  object dsAssigned: TDataSource
    DataSet = datAssigned
    Left = 768
    Top = 169
  end
  object qryGeneralOptions: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.OptionGeneralCategories')
    Left = 817
    Top = 529
  end
  object qryMainCategories: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.OptionMainCategories')
    Left = 817
    Top = 577
  end
  object qrySubCategories: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM CompanyOptions.dbo.OptionSubCategories'
      '')
    Left = 817
    Top = 625
  end
  object qryProjectOptions: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PO.ID'
      #9',PO.OptionCode'
      #9',PO.Description AS ProjectOptionDescription'
      #9',AC.GeneralCategoryID'
      #9',GC.Description AS GeneralCategory'
      #9',AC.MainCategoryID'
      #9',MC.Description AS MainCategory'
      #9',MC.MainSort AS MainCategorySort'
      #9',AC.SubCategoryID AS OptionsSubCategoryID'
      #9',SC.Description AS SubCategory'
      'FROM CompanyOptions.dbo.ProjectOptions PO'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.B' +
        'uilderOptionsID'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionGeneralCategories GC ON GC.' +
        'ID = AC.GeneralCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.ID ' +
        '= AC.MainCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionSubCategories SC ON SC.ID =' +
        ' AC.SubCategoryID'
      'WHERE PO.ProjectID = :ProjectID')
    Left = 753
    Top = 265
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsGeneralOptions: TDataSource
    DataSet = qryGeneralOptions
    Left = 849
    Top = 529
  end
  object dsMainCategories: TDataSource
    DataSet = qryMainCategories
    Left = 848
    Top = 576
  end
  object dsSubCategories: TDataSource
    DataSet = qrySubCategories
    Left = 849
    Top = 625
  end
  object dsProjectOptions: TDataSource
    DataSet = qryProjectOptions
    Left = 785
    Top = 265
  end
  object qryAvailable: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT PO.ID'
      #9',PO.OptionCode'
      #9',PO.Description AS ProjectOptionDescription'
      #9',AC.GeneralCategoryID'
      #9',GC.Description AS GeneralCategory'
      #9',AC.MainCategoryID'
      #9',MC.Description AS MainCategory'
      #9',MC.MainSort AS MainCategorySort'
      #9',AC.SubCategoryID AS OptionsSubCategoryID'
      #9',SC.Description AS SubCategory'
      'FROM CompanyOptions.dbo.ProjectOptions PO'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.B' +
        'uilderOptionsID'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        ' '#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID' +
        ' = O.CategoriesID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionGeneralCategories GC ON GC.' +
        'ID = AC.GeneralCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.ID ' +
        '= AC.MainCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionSubCategories SC ON SC.ID =' +
        ' AC.SubCategoryID'
      'WHERE PO.ProjectID = :ProjectID')
    Left = 1116
    Top = 265
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsAvailable: TDataSource
    DataSet = qryAvailable
    Left = 1148
    Top = 265
  end
end
