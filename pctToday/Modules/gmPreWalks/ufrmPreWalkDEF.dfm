object frmPreWalkDEF: TfrmPreWalkDEF
  Left = 0
  Top = 0
  Caption = 'Walk Thru Data Entry'
  ClientHeight = 726
  ClientWidth = 1109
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1109
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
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
      Images = dmPreWalks.ButtonImageList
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
      object btnProcess: TToolButton
        Left = 133
        Top = 0
        Hint = 'Update Process Walk Thru Dates'
        Caption = 'Process'
        ImageIndex = 17
        OnClick = btnProcessClick
      end
      object ToolButton2: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
    end
  end
  object pnlPreWalk: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 401
    Height = 685
    Align = alLeft
    Buttons = []
    Caption = 'Walk Thru'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 107
      Top = 30
      Width = 11
      Height = 13
      Caption = 'ID'
    end
    object Label2: TLabel
      Left = 93
      Top = 57
      Width = 25
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job#'
      FocusControl = edtJobNum
    end
    object Label3: TLabel
      Left = 37
      Top = 84
      Width = 81
      Height = 13
      Alignment = taRightJustify
      Caption = 'Date of Pre Walk'
      FocusControl = edtDateofPreWalk
    end
    object Label4: TLabel
      Left = 67
      Top = 111
      Width = 51
      Height = 13
      Alignment = taRightJustify
      Caption = 'PreWalkBy'
      FocusControl = edtPreWalkBy
    end
    object Label5: TLabel
      Left = 6
      Top = 138
      Width = 112
      Height = 13
      Alignment = taRightJustify
      Caption = 'Is This a Lived in House'
      FocusControl = edtIsThisaLivedinHouse
    end
    object Label6: TLabel
      Left = 62
      Top = 165
      Width = 56
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sale Person'
      FocusControl = edtSalePerson
    end
    object Label7: TLabel
      Left = 40
      Top = 192
      Width = 78
      Height = 13
      Alignment = taRightJustify
      Caption = 'Emergency Calls'
      FocusControl = edtEmergencyCalls
    end
    object Label8: TLabel
      Left = 42
      Top = 219
      Width = 76
      Height = 13
      Alignment = taRightJustify
      Caption = 'Are Breaker Off'
      FocusControl = edtBreakers
    end
    object Label9: TLabel
      Left = 67
      Top = 246
      Width = 51
      Height = 13
      Alignment = taRightJustify
      Caption = 'Area Clear'
      FocusControl = edtAreaClear
    end
    object Label10: TLabel
      Left = 53
      Top = 273
      Width = 65
      Height = 13
      Alignment = taRightJustify
      Caption = 'Safety Cones'
      FocusControl = edtSafetyCones
    end
    object Label11: TLabel
      Left = 24
      Top = 300
      Width = 94
      Height = 13
      Alignment = taRightJustify
      Caption = 'Hand Rails Installed'
      FocusControl = edtHandRails
    end
    object Label12: TLabel
      Left = 61
      Top = 327
      Width = 57
      Height = 13
      Alignment = taRightJustify
      Caption = 'Rest Rooms'
      FocusControl = edtRestRooms
    end
    object Label13: TLabel
      Left = 56
      Top = 354
      Width = 62
      Height = 13
      Alignment = taRightJustify
      Caption = 'Truck Access'
      FocusControl = edtTruckAccess
    end
    object Label14: TLabel
      Left = 36
      Top = 381
      Width = 82
      Height = 13
      Alignment = taRightJustify
      Caption = 'Building Entrance'
      FocusControl = edtBuildingEntrance
    end
    object Label15: TLabel
      Left = 42
      Top = 408
      Width = 76
      Height = 13
      Alignment = taRightJustify
      Caption = 'Floor Protection'
      FocusControl = edtFloorProtection
    end
    object Label16: TLabel
      Left = 15
      Top = 435
      Width = 103
      Height = 13
      Alignment = taRightJustify
      Caption = 'Type Floor Protection'
      FocusControl = edtTypeFloorProtection
    end
    object Label17: TLabel
      Left = 48
      Top = 462
      Width = 70
      Height = 13
      Alignment = taRightJustify
      Caption = 'Place Cabinets'
      FocusControl = edtPlaceCabinets
    end
    object Label18: TLabel
      Left = 46
      Top = 489
      Width = 72
      Height = 13
      Alignment = taRightJustify
      Caption = 'Install Toe Skin'
      FocusControl = edtInstallToeSkin
    end
    object Label19: TLabel
      Left = 26
      Top = 516
      Width = 92
      Height = 13
      Alignment = taRightJustify
      Caption = 'Cut Down Cabinets'
      FocusControl = edtCutDownCabinets
    end
    object Label20: TLabel
      Left = 62
      Top = 543
      Width = 56
      Height = 13
      Alignment = taRightJustify
      Caption = 'Install Days'
      FocusControl = edtInstallDays
    end
    object Label21: TLabel
      Left = 26
      Top = 570
      Width = 92
      Height = 13
      Alignment = taRightJustify
      Caption = 'How many Installer'
      FocusControl = edtInstallerCount
    end
    object Label22: TLabel
      Left = 49
      Top = 597
      Width = 69
      Height = 13
      Alignment = taRightJustify
      Caption = 'Place Garbage'
      FocusControl = edtPlaceGarbage
    end
    object Label23: TLabel
      Left = 17
      Top = 624
      Width = 101
      Height = 13
      Alignment = taRightJustify
      Caption = 'PCT Charge Garbage'
      FocusControl = edtChargeGarbage
    end
    object Label24: TLabel
      Left = 69
      Top = 651
      Width = 49
      Height = 13
      Alignment = taRightJustify
      Caption = 'Start Time'
      FocusControl = edtStartTime
    end
    object edtJobNum: TcxDBTextEdit
      Left = 124
      Top = 54
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 89
    end
    object edtDateofPreWalk: TcxDBDateEdit
      Left = 124
      Top = 81
      DataBinding.DataField = 'DateofPreWalk'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 89
    end
    object edtPreWalkBy: TcxDBTextEdit
      Left = 124
      Top = 108
      DataBinding.DataField = 'PreWalkBy'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
    object edtIsThisaLivedinHouse: TcxDBTextEdit
      Left = 124
      Top = 135
      DataBinding.DataField = 'IsThisaLivedinHouse'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 225
    end
    object edtSalePerson: TcxDBTextEdit
      Left = 124
      Top = 162
      DataBinding.DataField = 'SalePerson'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 121
    end
    object edtEmergencyCalls: TcxDBTextEdit
      Left = 124
      Top = 189
      DataBinding.DataField = 'EmergencyCalls'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 225
    end
    object edtBreakers: TcxDBTextEdit
      Left = 124
      Top = 216
      DataBinding.DataField = 'Breakers'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 225
    end
    object edtAreaClear: TcxDBTextEdit
      Left = 124
      Top = 243
      DataBinding.DataField = 'AreaClear'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 225
    end
    object edtSafetyCones: TcxDBTextEdit
      Left = 124
      Top = 270
      DataBinding.DataField = 'SafetyCones'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 225
    end
    object edtHandRails: TcxDBTextEdit
      Left = 124
      Top = 297
      DataBinding.DataField = 'HandRails'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 225
    end
    object edtRestRooms: TcxDBTextEdit
      Left = 124
      Top = 324
      DataBinding.DataField = 'RestRooms'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 225
    end
    object edtTruckAccess: TcxDBTextEdit
      Left = 124
      Top = 351
      DataBinding.DataField = 'TruckAccess'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 225
    end
    object edtBuildingEntrance: TcxDBTextEdit
      Left = 124
      Top = 378
      DataBinding.DataField = 'BuildingEntrance'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 225
    end
    object edtFloorProtection: TcxDBTextEdit
      Left = 124
      Top = 405
      DataBinding.DataField = 'FloorProtection'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 225
    end
    object edtTypeFloorProtection: TcxDBTextEdit
      Left = 124
      Top = 432
      DataBinding.DataField = 'TypeFloorProtection'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 225
    end
    object edtPlaceCabinets: TcxDBTextEdit
      Left = 124
      Top = 459
      DataBinding.DataField = 'PlaceCabinets'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 225
    end
    object edtInstallToeSkin: TcxDBTextEdit
      Left = 124
      Top = 486
      DataBinding.DataField = 'InstallToeSkin'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 225
    end
    object edtCutDownCabinets: TcxDBTextEdit
      Left = 124
      Top = 513
      DataBinding.DataField = 'CutDownCabinets'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 225
    end
    object edtInstallDays: TcxDBTextEdit
      Left = 124
      Top = 540
      DataBinding.DataField = 'InstallDays'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 225
    end
    object edtInstallerCount: TcxDBTextEdit
      Left = 124
      Top = 567
      DataBinding.DataField = 'InstallerCount'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 225
    end
    object edtPlaceGarbage: TcxDBTextEdit
      Left = 124
      Top = 594
      DataBinding.DataField = 'PlaceGarbage'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 20
      Width = 225
    end
    object edtChargeGarbage: TcxDBTextEdit
      Left = 124
      Top = 621
      DataBinding.DataField = 'ChargeGarbage'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Width = 225
    end
    object edtStartTime: TcxDBTextEdit
      Left = 124
      Top = 648
      DataBinding.DataField = 'StartTime'
      DataBinding.DataSource = dsPreWalk
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 22
      Width = 60
    end
    object edtProcessed: TcxDBCheckBox
      Left = 280
      Top = 30
      Caption = 'Processed'
      DataBinding.DataField = 'Processed'
      DataBinding.DataSource = dsPreWalk
      Enabled = False
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
    end
    object edtID: TcxDBCurrencyEdit
      Left = 124
      Top = 27
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsPreWalk
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 24
      Width = 60
    end
    object btnGetJobInfo: TButton
      Left = 224
      Top = 54
      Width = 75
      Height = 21
      Caption = 'Get Job Info'
      TabOrder = 25
      Visible = False
      OnClick = btnGetJobInfoClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 401
    Top = 41
    Width = 708
    Height = 685
    Align = alClient
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdJobInfo: TcxGrid
      Left = 1
      Top = 24
      Width = 700
      Height = 654
      Align = alClient
      TabOrder = 0
      object tvJobInfo: TcxGridDBTableView
        OnEditing = tvJobInfoEditing
        DataController.DataSource = dsJobInfo
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPreWalks.styOddRow
        object tvJobInfoID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 57
        end
        object tvJobInfoJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 49
        end
        object tvJobInfoPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 49
        end
        object tvJobInfoJob_name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobInfoJob_Location: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobInfosvc_CompletedBy: TcxGridDBColumn
          Caption = 'Completed By'
          DataBinding.FieldName = 'svc_CompletedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobInfosvc_PlanWalkThru: TcxGridDBColumn
          Caption = 'Plan Walk Thru'
          DataBinding.FieldName = 'svc_PlanWalkThru'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobInfosvc_PlanWalkThruComp: TcxGridDBColumn
          Caption = 'Plan Walk Thru Complete'
          DataBinding.FieldName = 'svc_PlanWalkThruComp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvJobInfo: TcxGridLevel
        GridView = tvJobInfo
      end
    end
  end
  object alDB: TActionList
    Images = dmPreWalks.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 232
    Top = 240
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datPreWalk: TADODataSet
    Connection = dmPreWalks.conMPCS
    CursorType = ctStatic
    AfterOpen = datPreWalkAfterOpen
    CommandText = 'SELECT *'#13#10'FROM PreWalks'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 2
      end>
    Left = 232
    Top = 288
    object datPreWalkID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object datPreWalkJobNum: TStringField
      FieldName = 'JobNum'
      Size = 10
    end
    object datPreWalkDateofPreWalk: TDateTimeField
      FieldName = 'DateofPreWalk'
    end
    object datPreWalkPreWalkBy: TStringField
      FieldName = 'PreWalkBy'
      Size = 50
    end
    object datPreWalkIsThisaLivedinHouse: TStringField
      FieldName = 'IsThisaLivedinHouse'
      Size = 10
    end
    object datPreWalkSalePerson: TStringField
      FieldName = 'SalePerson'
      Size = 50
    end
    object datPreWalkEmergencyCalls: TStringField
      FieldName = 'EmergencyCalls'
      Size = 10
    end
    object datPreWalkBreakers: TStringField
      FieldName = 'Breakers'
      Size = 10
    end
    object datPreWalkAreaClear: TStringField
      FieldName = 'AreaClear'
      Size = 10
    end
    object datPreWalkSafetyCones: TStringField
      FieldName = 'SafetyCones'
      Size = 10
    end
    object datPreWalkHandRails: TStringField
      FieldName = 'HandRails'
      Size = 10
    end
    object datPreWalkRestRooms: TStringField
      FieldName = 'RestRooms'
      Size = 10
    end
    object datPreWalkTruckAccess: TStringField
      FieldName = 'TruckAccess'
      Size = 50
    end
    object datPreWalkBuildingEntrance: TStringField
      FieldName = 'BuildingEntrance'
      Size = 50
    end
    object datPreWalkFloorProtection: TStringField
      FieldName = 'FloorProtection'
      Size = 10
    end
    object datPreWalkTypeFloorProtection: TStringField
      FieldName = 'TypeFloorProtection'
      Size = 50
    end
    object datPreWalkPlaceCabinets: TStringField
      FieldName = 'PlaceCabinets'
      Size = 50
    end
    object datPreWalkInstallToeSkin: TStringField
      FieldName = 'InstallToeSkin'
      Size = 10
    end
    object datPreWalkCutDownCabinets: TStringField
      FieldName = 'CutDownCabinets'
      Size = 10
    end
    object datPreWalkInstallDays: TStringField
      FieldName = 'InstallDays'
      Size = 10
    end
    object datPreWalkInstallerCount: TStringField
      FieldName = 'InstallerCount'
      Size = 10
    end
    object datPreWalkPlaceGarbage: TStringField
      FieldName = 'PlaceGarbage'
      Size = 50
    end
    object datPreWalkChargeGarbage: TStringField
      FieldName = 'ChargeGarbage'
      Size = 10
    end
    object datPreWalkStartTime: TStringField
      FieldName = 'StartTime'
      Size = 10
    end
    object datPreWalkProcessed: TBooleanField
      FieldName = 'Processed'
    end
  end
  object dsPreWalk: TDataSource
    DataSet = datPreWalk
    Left = 232
    Top = 336
  end
  object updJob: TADOCommand
    CommandText = 
      'DECLARE @DASH BIT'#13#10'DECLARE @RECORDCOUNT INT = 0'#13#10#13#10'IF CURSOR_STA' +
      'TUS('#39'global'#39','#39'cursorTable'#39')>=-1'#13#10'BEGIN'#13#10#9'DEALLOCATE cursorTable'#13 +
      #10'END'#13#10#13#10'DECLARE @ID INT '#13#10'DECLARE @JOBNUM VARCHAR(10) = :Jobnum'#13 +
      #10'DECLARE @PREWALK DATETIME'#13#10' '#13#10'DECLARE cursorTable CURSOR FOR'#13#10'S' +
      'ELECT ID, JobNum, DateofPreWalk FROM PreWalks WHERE ISNULL(Proce' +
      'ssed,0) = 0 AND JobNum = @JOBNUM'#13#10' '#13#10'OPEN cursorTable'#13#10' '#13#10'-- Per' +
      'form the first fetch.'#13#10'FETCH NEXT FROM cursorTable INTO @ID, @JO' +
      'BNUM, @PREWALK'#13#10' '#13#10'-- Check @@FETCH_STATUS to see if there are a' +
      'ny more rows to fetch.'#13#10'WHILE @@FETCH_STATUS = 0'#13#10'BEGIN'#13#10'   -- T' +
      'his is executed as long as the previous fetch succeeds.'#13#10'   -- D' +
      'o stuff'#13#10#13#10#9'SET @DASH = CHARINDEX('#39'-'#39',@JOBNUM) '#13#10#9'IF @DASH = 1'#13#10 +
      #9'BEGIN'#13#10#13#10#9#9'SELECT @RECORDCOUNT = COUNT(*)'#13#10#9#9'FROM PreWalks WT'#13#10 +
      #9#9#9'INNER JOIN PCJobData JD ON '#13#10#9#9#9#9'CASE WHEN LEN(JD.Part) = 0 T' +
      'HEN CAST(JD.JobNum AS VARCHAR(10)) '#13#10#9#9#9#9#9'ELSE CAST(JD.JobNum AS' +
      ' VARCHAR(10))+'#39'-'#39'+SUBSTRING(JD.Part,1,1) '#13#10#9#9#9#9'END = WT.JobNum'#13#10 +
      #9#9'WHERE WT.JobNum = @JOBNUM'#13#10#13#10#9#9'IF @RECORDCOUNT <> 0'#13#10#9#9'BEGIN'#13#10 +
      #9#9#9'UPDATE PCJobData SET svc_PlanWalkThruComp = @PREWALK'#13#10#9#9#9'WHER' +
      'E CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) '#13#10#9#9#9 +
      #9#9'ELSE CAST(JobNum AS VARCHAR(10))+'#39'-'#39'+SUBSTRING(Part,1,1) END =' +
      ' @JOBNUM'#13#10#9#9#9#9'AND ISNUMERIC(SUBSTRING(Part,1,1)) = 1'#13#10#9#9#9#9'AND sv' +
      'c_PlanWalkThruComp IS NULL'#13#10#13#10#9#9#9'UPDATE PreWalks SET Processed =' +
      ' 1 WHERE ID = @ID'#13#10#13#10#9#9#9'SELECT ID, JobNum, Part, svc_PlanWalkThr' +
      'uComp '#13#10#9#9#9#9',SUBSTRING(Part,1,1)'#13#10#9#9#9#9',CASE WHEN LEN(Part) = 0 T' +
      'HEN CAST(JobNum AS VARCHAR(10)) ELSE CAST(JobNum AS VARCHAR(10))' +
      '+'#39'-'#39'+SUBSTRING(Part,1,1) END'#13#10#9#9#9'FROM PCJobData '#13#10#9#9#9'WHERE CASE ' +
      'WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE CAST(Jo' +
      'bNum AS VARCHAR(10))+'#39'-'#39'+SUBSTRING(Part,1,1) END = @JOBNUM'#13#10#9#9#9#9 +
      'AND ISNUMERIC(SUBSTRING(Part,1,1)) = 1'#13#10#9#9'END'#13#10#13#10#9'END'#13#10#9'ELSE'#13#10#9'B' +
      'EGIN'#13#10#9#9'SELECT @RECORDCOUNT = COUNT(*)'#13#10#9#9'FROM PreWalks WT'#13#10#9#9#9'I' +
      'NNER JOIN PCJobData JD ON CAST(JD.JobNum AS VARCHAR(10)) = WT.Jo' +
      'bNum'#13#10#9#9'WHERE WT.JobNum = @JOBNUM'#13#10#9#9#13#10#9#9'IF @RECORDCOUNT <> 0'#13#10#9 +
      #9'BEGIN'#13#10#9#9#9'UPDATE PCJobData SET svc_PlanWalkThruComp = @PREWALK'#13 +
      #10#9#9#9'WHERE CAST(JobNum AS VARCHAR(10)) = @JOBNUM'#13#10#9#9#9#9'AND ISNUMER' +
      'IC(SUBSTRING(Part,1,1)) = 0'#13#10#9#9#9#9'AND svc_PlanWalkThruComp IS NUL' +
      'L'#13#10#13#10#9#9#9'UPDATE PreWalks SET Processed = 1 WHERE ID = @ID'#13#10#13#10#9#9#9'S' +
      'ELECT ID, JobNUm, Part, svc_PlanWalkThruComp '#13#10#9#9#9#9',SUBSTRING(Pa' +
      'rt,1,1)'#13#10#9#9#9#9',CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHA' +
      'R(10)) ELSE CAST(JobNum AS VARCHAR(10))+'#39'-'#39'+SUBSTRING(Part,1,1) ' +
      'END'#13#10#9#9#9'FROM PCJobData '#13#10#9#9#9'WHERE CAST(JobNum AS VARCHAR(10)) = ' +
      '@JOBNUM'#13#10#9#9#9#9'AND ISNUMERIC(SUBSTRING(Part,1,1)) = 0'#13#10#9#9'END'#13#10#9'END' +
      #13#10#9'FETCH NEXT FROM cursorTable INTO @ID, @JOBNUM, @PREWALK'#13#10'END'#13 +
      #10' '#13#10'CLOSE cursorTable;'#13#10'DEALLOCATE cursorTable;'
    Connection = dmPreWalks.conMPCS
    Parameters = <
      item
        Name = 'JobNum'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 232
    Top = 528
  end
  object datJobInfo: TADODataSet
    Connection = dmPreWalks.conMPCS
    CursorType = ctStatic
    CommandText = 
      'DECLARE @JOBNUM VARCHAR(20) = :JobNum'#13#10'SET @JOBNUM = @JOBNUM + '#39 +
      '%'#39#13#10'SELECT ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Job_name'#13#10#9',Job_Location'#13#10#9',s' +
      'vc_PlanWalkThru'#13#10#9',svc_PlanWalkThruComp'#13#10#9',svc_CompletedBy'#13#10'FROM' +
      ' PCJobData '#13#10'WHERE CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS V' +
      'ARCHAR(20)) ELSE CAST(JobNum AS VARCHAR(20))+'#39'-'#39'+Part END LIKE @' +
      'JOBNUM'
    Parameters = <
      item
        Name = 'JobNum'
        DataType = ftString
        Size = 5
        Value = '46327'
      end>
    Left = 680
    Top = 271
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 680
    Top = 319
  end
end
