object frmWalkinsDEF: TfrmWalkinsDEF
  Left = 0
  Top = 0
  Caption = 'Walk Ins DEF'
  ClientHeight = 822
  ClientWidth = 1027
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
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 1027
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object pnlPrint: TPanel
    Left = 0
    Top = 42
    Width = 1027
    Height = 398
    Align = alTop
    TabOrder = 1
    object pnlWalkInInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1025
      Height = 248
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Walk in Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object cxLabel1: TcxLabel
        Left = 23
        Top = 24
        Caption = 'Customer Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 114
      end
      object cxLabel2: TcxLabel
        Left = 66
        Top = 51
        Caption = 'Phone #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 5
        AnchorX = 114
      end
      object cxLabel3: TcxLabel
        Left = 81
        Top = 78
        Caption = 'Email'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 114
      end
      object cxLabel4: TcxLabel
        Left = 70
        Top = 105
        Caption = 'Street #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 7
        AnchorX = 114
      end
      object cxLabel5: TcxLabel
        Left = 45
        Top = 132
        Caption = 'Street Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 114
      end
      object cxLabel6: TcxLabel
        Left = 51
        Top = 159
        Caption = 'Suite / P.O.'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 114
      end
      object cxLabel7: TcxLabel
        Left = 89
        Top = 188
        Caption = 'City'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 1
        AnchorX = 114
      end
      object cxLabel8: TcxLabel
        Left = 84
        Top = 213
        Caption = 'State'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 114
      end
      object cxLabel9: TcxLabel
        Left = 519
        Top = 24
        Caption = 'Notes'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 9
        AnchorX = 554
      end
      object cxLabel10: TcxLabel
        Left = 205
        Top = 213
        Caption = 'Zip'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        AnchorX = 226
      end
      object edtName: TcxDBTextEdit
        Left = 120
        Top = 23
        DataBinding.DataField = 'Name'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        TabOrder = 10
        Width = 250
      end
      object edtPhone: TcxDBTextEdit
        Left = 120
        Top = 50
        DataBinding.DataField = 'Phone'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        TabOrder = 11
        Width = 137
      end
      object edtEmail: TcxDBTextEdit
        Left = 120
        Top = 77
        DataBinding.DataField = 'Email'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        TabOrder = 12
        Width = 250
      end
      object edtStreetNumber: TcxDBTextEdit
        Left = 120
        Top = 104
        DataBinding.DataField = 'StreetNumber'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        TabOrder = 13
        Width = 57
      end
      object edtStreetName: TcxDBTextEdit
        Left = 120
        Top = 131
        DataBinding.DataField = 'StreetName'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        TabOrder = 14
        Width = 250
      end
      object edtSuitePOBox: TcxDBTextEdit
        Left = 120
        Top = 158
        DataBinding.DataField = 'SuitePOBox'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        TabOrder = 15
        Width = 137
      end
      object edtState: TcxDBTextEdit
        Left = 120
        Top = 212
        DataBinding.DataField = 'State'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        TabOrder = 17
        Width = 41
      end
      object cbCity: TcxDBLookupComboBox
        Left = 120
        Top = 185
        DataBinding.DataField = 'City'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'City'
        Properties.ListColumns = <
          item
            FieldName = 'City'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsCities
        TabOrder = 16
        Width = 185
      end
      object edtZip: TcxDBTextEdit
        Left = 232
        Top = 212
        DataBinding.DataField = 'Zip'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        TabOrder = 18
        Width = 73
      end
      object mNotes: TcxDBMemo
        Left = 560
        Top = 24
        DataBinding.DataField = 'Notes'
        DataBinding.DataSource = dsWalkIn
        TabOrder = 19
        Height = 211
        Width = 393
      end
    end
    object pnlMeetingInfo: TJvCaptionPanel
      Left = 1
      Top = 249
      Width = 424
      Height = 148
      Align = alLeft
      AutoDrag = False
      Buttons = []
      Caption = 'Meeting Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object cxLabel11: TcxLabel
        Left = 11
        Top = 24
        Caption = 'Walk in Date'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 81
      end
      object cxLabel12: TcxLabel
        Left = 9
        Top = 54
        Caption = 'Walk in Time'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 1
        AnchorX = 81
      end
      object cxLabel13: TcxLabel
        Left = 28
        Top = 84
        Caption = 'Met With'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 81
      end
      object cxLabel14: TcxLabel
        Left = 31
        Top = 116
        Caption = 'Location'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        AnchorX = 81
      end
      object edtWalkInDate: TcxDBDateEdit
        Left = 87
        Top = 23
        DataBinding.DataField = 'WalkInDateTime'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 4
        Width = 121
      end
      object edtWalkInTime: TcxDBTimeEdit
        Left = 87
        Top = 53
        DataBinding.DataField = 'WalkInDateTime'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        Properties.TimeFormat = tfHourMin
        Properties.Use24HourFormat = False
        TabOrder = 5
        Width = 121
      end
      object cbMeetingWithBadgeNumber: TcxDBLookupComboBox
        Left = 87
        Top = 83
        DataBinding.DataField = 'MeetingWithBadgeNumber'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'BadgeNumber'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsMeetingWith
        TabOrder = 6
        Width = 168
      end
      object cbLocation: TcxDBComboBox
        Left = 87
        Top = 114
        DataBinding.DataField = 'Location'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Brentwood'
          'Pleasanton')
        TabOrder = 7
        Width = 168
      end
    end
    object pnlProjectInfo: TJvCaptionPanel
      Left = 425
      Top = 249
      Width = 601
      Height = 148
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Project Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object cxLabel15: TcxLabel
        Left = 25
        Top = 24
        Caption = 'Contractor Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 121
      end
      object cxLabel16: TcxLabel
        Left = 33
        Top = 59
        Caption = 'Type of Project :'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 1
        AnchorX = 121
      end
      object cxLabel17: TcxLabel
        Left = 34
        Top = 84
        Caption = 'Scope of Work :'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 121
      end
      object edtContractorName: TcxDBTextEdit
        Left = 127
        Top = 23
        DataBinding.DataField = 'ContractorName'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 250
      end
      object ckRemodel: TcxDBCheckBox
        Left = 144
        Top = 59
        Caption = 'Remodel'
        DataBinding.DataField = 'Remodel'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 4
      end
      object ckNewConstruction: TcxDBCheckBox
        Left = 223
        Top = 59
        Caption = 'New Construction'
        DataBinding.DataField = 'NewConstruction'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 5
      end
      object ckAddition: TcxDBCheckBox
        Left = 373
        Top = 59
        Caption = 'Addition'
        DataBinding.DataField = 'Addition'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 6
      end
      object ckKitchen: TcxDBCheckBox
        Left = 144
        Top = 84
        Caption = 'Kitchen'
        DataBinding.DataField = 'Kitchen'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 7
      end
      object ckBath: TcxDBCheckBox
        Left = 374
        Top = 84
        Caption = 'Bath'
        DataBinding.DataField = 'Bath'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 8
      end
      object ckEntertainmentCenter: TcxDBCheckBox
        Left = 223
        Top = 84
        Caption = 'Entertainment Center'
        DataBinding.DataField = 'EntertainmentCenter'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 9
      end
      object ckWholeHouse: TcxDBCheckBox
        Left = 455
        Top = 85
        Caption = 'Whole House'
        DataBinding.DataField = 'WholeHouse'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 10
      end
      object cxLabel18: TcxLabel
        Left = 15
        Top = 116
        Caption = 'Cabinets'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 11
        AnchorX = 65
      end
      object cbCabinets: TcxDBImageComboBox
        Left = 72
        Top = 114
        DataBinding.DataField = 'Cabinets'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end>
        TabOrder = 12
        Width = 66
      end
      object cxLabel19: TcxLabel
        Left = 147
        Top = 116
        Caption = 'Appliances'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 13
        AnchorX = 209
      end
      object cbAppliances: TcxDBImageComboBox
        Left = 215
        Top = 114
        DataBinding.DataField = 'Appliances'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end>
        TabOrder = 14
        Width = 66
      end
      object cxLabel20: TcxLabel
        Left = 289
        Top = 116
        Caption = 'Solid Surface'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 15
        AnchorX = 361
      end
      object cbSolidSurfaces: TcxDBImageComboBox
        Left = 367
        Top = 114
        DataBinding.DataField = 'SolidSurfaces'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end>
        TabOrder = 16
        Width = 66
      end
      object cxLabel21: TcxLabel
        Left = 442
        Top = 116
        Caption = 'Flooring'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 17
        AnchorX = 490
      end
      object cbFlooring: TcxDBImageComboBox
        Left = 496
        Top = 114
        DataBinding.DataField = 'Flooring'
        DataBinding.DataSource = dsWalkIn
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end>
        TabOrder = 18
        Width = 66
      end
    end
  end
  object pnlFollowUps: TJvCaptionPanel
    Left = 0
    Top = 440
    Width = 1027
    Height = 382
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Followup Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdFollowUps: TcxGrid
      Left = 1
      Top = 24
      Width = 1019
      Height = 351
      Align = alClient
      TabOrder = 0
      object tvFollowUps: TcxGridDBTableView
        OnKeyDown = tvFollowUpsKeyDown
        OnCanFocusRecord = tvFollowUpsCanFocusRecord
        OnEditing = tvFollowUpsEditing
        OnEditKeyDown = tvFollowUpsEditKeyDown
        DataController.DataSource = dsFollowUps
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        NewItemRow.InfoText = 'Click here to add Follow Up'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmWalkins.styOddRow
        OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
        OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
        object tvFollowUpsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvFollowUpsWalkInID: TcxGridDBColumn
          Caption = 'WalkIn ID'
          DataBinding.FieldName = 'WalkInID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvFollowUpsLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvFollowUpsLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvFollowUpsContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvFollowUpsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 525
        end
        object tvFollowUpsActionTaken: TcxGridDBColumn
          Caption = 'Action Taken'
          DataBinding.FieldName = 'ActionTaken'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'MethodOfContact'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsActionTaken
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvFollowUpsFollowUpDate: TcxGridDBColumn
          Caption = 'Next Follow-Up Date'
          DataBinding.FieldName = 'FollowUpDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvFollowUps: TcxGridLevel
        GridView = tvFollowUps
      end
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end
          item
            Action = acPrint
            Caption = '&Print'
            ImageIndex = 7
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmWalkins.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 400
    Top = 97
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Caption = 'New'
      Hint = 'New Program'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
    object acPrint: TAction
      Caption = 'Print'
      ImageIndex = 7
      OnExecute = acPrintExecute
    end
  end
  object datWalkIn: TFDQuery
    AfterPost = datWalkInAfterPost
    OnNewRecord = datWalkInNewRecord
    Connection = dmWalkins.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM Walkins'
      'WHERE ID = :ID'
      '')
    Left = 425
    Top = 155
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsWalkIn: TDataSource
    DataSet = datWalkIn
    Left = 457
    Top = 155
  end
  object qryCities: TFDQuery
    Connection = dmWalkins.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Cities'
      'ORDER BY City')
    Left = 345
    Top = 219
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 377
    Top = 219
  end
  object qryMeetingWith: TFDQuery
    Connection = dmWalkins.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT W.ID'
      #9',W.BadgeNumber'
      #9',E.FullName'
      'FROM WalkinMeetingWith W'
      
        #9'INNER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = W.BadgeNum' +
        'ber'
      'ORDER BY E.FullName')
    Left = 289
    Top = 331
  end
  object dsMeetingWith: TDataSource
    DataSet = qryMeetingWith
    Left = 321
    Top = 331
  end
  object datFollowUps: TFDQuery
    BeforePost = datFollowUpsBeforePost
    OnNewRecord = datFollowUpsNewRecord
    Connection = dmWalkins.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CHangeLog_WalkIns'
      'WHERE WalkInID = :WalkInID')
    Left = 168
    Top = 568
    ParamData = <
      item
        Name = 'WALKINID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsFollowUps: TDataSource
    DataSet = datFollowUps
    Left = 200
    Top = 568
  end
  object qryActionTaken: TFDQuery
    Connection = dmWalkins.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MethodOfContactBusiness'
      'ORDER BY MethodOfContact')
    Left = 440
    Top = 520
  end
  object dsActionTaken: TDataSource
    DataSet = qryActionTaken
    Left = 472
    Top = 520
  end
  object PrintDialog1: TPrintDialog
    Left = 377
    Top = 552
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 448
    Top = 16
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = pnlPrint
      PageNumberFormat = pnfNumeral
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
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Walk in Info')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
end
