object frmAppointmentScorecard: TfrmAppointmentScorecard
  Left = 1098
  Top = 392
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Appointment Scorecard'
  ClientHeight = 562
  ClientWidth = 702
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 702
    Height = 237
    Align = alTop
    Buttons = []
    Caption = 'Workorder Information'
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
    TabOrder = 1
    ExplicitLeft = 33
    ExplicitTop = 94
    ExplicitWidth = 644
    object lblWoNumber: TcxLabel
      Left = 52
      Top = 21
      Caption = 'Workorder #'
    end
    object edWoNumber: TcxDBTextEdit
      Left = 123
      Top = 20
      DataBinding.DataField = 'wonum'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 55
    end
    object lblJobNumber: TcxLabel
      Left = 186
      Top = 21
      Caption = 'Job #'
    end
    object edJobNumber: TcxDBTextEdit
      Left = 220
      Top = 20
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 50
    end
    object lblPart: TcxLabel
      Left = 280
      Top = 21
      Caption = 'Part'
    end
    object edPart: TcxDBTextEdit
      Left = 303
      Top = 20
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 35
    end
    object lblContractor: TcxLabel
      Left = 62
      Top = 47
      Caption = 'Contractor'
    end
    object edContractor: TcxDBTextEdit
      Left = 123
      Top = 46
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 216
    end
    object lblJobName: TcxLabel
      Left = 67
      Top = 73
      Caption = 'Job Name'
    end
    object edJobName: TcxDBTextEdit
      Left = 123
      Top = 72
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 216
    end
    object lblJobLocation: TcxLabel
      Left = 54
      Top = 151
      Caption = 'Job Location'
    end
    object lblStreetAddress: TcxLabel
      Left = 54
      Top = 125
      Caption = 'Street Name'
    end
    object edStreetName: TcxDBTextEdit
      Left = 123
      Top = 124
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 215
    end
    object lblLotNumber: TcxLabel
      Left = 206
      Top = 99
      Caption = '#'
    end
    object edStreetNum: TcxDBTextEdit
      Left = 123
      Top = 98
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 69
    end
    object lblStreetNum: TcxLabel
      Left = 73
      Top = 99
      Caption = 'Street #'
    end
    object edSuitePOBox: TcxDBTextEdit
      Left = 218
      Top = 98
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 52
    end
    object lblRegion: TcxLabel
      Left = 81
      Top = 178
      Caption = 'Region'
    end
    object cbRegion: TcxDBComboBox
      Left = 123
      Top = 177
      DataBinding.DataField = 'woRegion'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5'
        '6'
        '7'
        '8'
        '9'
        '10'
        '11'
        '12'
        '13'
        '14'
        '15')
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 59
    end
    object lblWorkorderClass: TcxLabel
      Left = 221
      Top = 178
      Caption = 'Class'
    end
    object cbWorkorderClass: TcxDBComboBox
      Left = 254
      Top = 177
      DataBinding.DataField = 'woclass'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.DropDownRows = 10
      Properties.Items.Strings = (
        'ADD'
        'CE'
        'CS'
        'DP2'
        'LC'
        'MISC'
        'MISC-D'
        'MISC-W'
        'PEND'
        'RT'
        'WARR')
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 20
      Width = 84
    end
    object lblComments: TcxLabel
      Left = 352
      Top = 107
      Caption = 'Comments'
    end
    object memComments: TcxDBMemo
      Left = 410
      Top = 106
      DataBinding.DataField = 'wocomments'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.ScrollBars = ssVertical
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 22
      Height = 53
      Width = 271
    end
    object cxLabel1: TcxLabel
      Left = 345
      Top = 166
      Caption = 'Parts and Instructions'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 61
      AnchorX = 406
    end
    object memParts: TcxDBMemo
      Left = 410
      Top = 165
      DataBinding.DataField = 'wodescription'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.ScrollBars = ssVertical
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 24
      Height = 58
      Width = 271
    end
    object cxLabel3: TcxLabel
      Left = 50
      Top = 205
      Caption = 'Scheduled By'
    end
    object edScheduledBy: TcxDBTextEdit
      Left = 123
      Top = 204
      DataBinding.DataField = 'woshippedby'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 26
      Width = 147
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 123
      Top = 150
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 27
      Width = 215
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 278
    Width = 702
    Height = 284
    Align = alClient
    Buttons = []
    Caption = 'Complete/Missing Information'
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
    ExplicitLeft = 40
    ExplicitTop = 337
    ExplicitWidth = 637
    ExplicitHeight = 300
    object Label3: TLabel
      Left = 476
      Top = 248
      Width = 63
      Height = 13
      Caption = 'Logged In By'
    end
    object Label4: TLabel
      Left = 261
      Top = 248
      Width = 74
      Height = 13
      Caption = 'Logged In Date'
    end
    object edApptCompleteDate: TcxDBDateEdit
      Left = 123
      Top = 245
      DataBinding.DataField = 'woappt_completedate'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 80
    end
    object cxLabel11: TcxLabel
      Left = 2
      Top = 245
      AutoSize = False
      Caption = 'Actual Complete Date'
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
      Width = 115
      AnchorX = 117
      AnchorY = 255
    end
    object cxLabel12: TcxLabel
      Left = -22
      Top = 50
      AutoSize = False
      Caption = '100% Complete'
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
      Width = 140
      AnchorX = 118
      AnchorY = 60
    end
    object edApptComplete: TcxDBComboBox
      Left = 123
      Top = 50
      DataBinding.DataField = 'woappt_complete'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnCloseUp = edApptCompletePropertiesCloseUp
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 80
    end
    object cxLabel14: TcxLabel
      Left = 5
      Top = 105
      Caption = 'Missing Items && Details'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object memMissingDetails: TcxDBMemo
      Left = 123
      Top = 104
      DataBinding.DataField = 'woappt_missing'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Height = 64
      Width = 216
    end
    object edApptLoggedBy: TcxDBTextEdit
      Left = 545
      Top = 245
      TabStop = False
      DataBinding.DataField = 'woappt_loggedinby'
      DataBinding.DataSource = dsWorkOrder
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
      TabOrder = 6
      Width = 80
    end
    object edApptLoggedDate: TcxDBDateEdit
      Left = 341
      Top = 245
      TabStop = False
      DataBinding.DataField = 'woappt_loggedindate'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 80
    end
    object cxLabel15: TcxLabel
      Left = 3
      Top = 23
      AutoSize = False
      Caption = 'Committed Date'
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
      Width = 115
      AnchorX = 118
      AnchorY = 33
    end
    object edApptCommitDate: TcxDBDateEdit
      Left = 123
      Top = 23
      DataBinding.DataField = 'woappt_commitdate'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 80
    end
    object memMissingReasons: TcxDBMemo
      Left = 123
      Top = 175
      DataBinding.DataField = 'woappt_reason'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Height = 64
      Width = 216
    end
    object cxLabel2: TcxLabel
      Left = 43
      Top = 176
      Caption = 'Missed Reason'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel4: TcxLabel
      Left = 210
      Top = 50
      AutoSize = False
      Caption = 'On Time'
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
      Width = 44
      AnchorX = 254
      AnchorY = 60
    end
    object edOnTime: TcxDBComboBox
      Left = 258
      Top = 50
      DataBinding.DataField = 'woapptontime'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnCloseUp = edOnTimePropertiesCloseUp
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 80
    end
    object cxLabel13: TcxLabel
      Left = 26
      Top = 78
      Caption = '# of Missing Items'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edMissingItems: TcxDBTextEdit
      Left = 123
      Top = 77
      DataBinding.DataField = 'woappt_missingitems'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 46
    end
    object lblMainDept: TcxLabel
      Left = 361
      Top = 24
      Caption = 'Main Department'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblSubDept: TcxLabel
      Left = 364
      Top = 51
      Caption = 'Sub-Department'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object memRoot: TcxDBMemo
      Left = 453
      Top = 104
      DataBinding.DataField = 'Missing_RootCause'
      DataBinding.DataSource = dsWorkOrder
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Height = 65
      Width = 228
    end
    object cxLabel5: TcxLabel
      Left = 387
      Top = 105
      Caption = 'Root Cause'
      Style.TextColor = clDefault
      Transparent = True
    end
    object cxLabel6: TcxLabel
      Left = 363
      Top = 174
      Caption = 'Countermeasure'
      Style.TextColor = clDefault
      Transparent = True
    end
    object memCounter: TcxDBMemo
      Left = 453
      Top = 173
      DataBinding.DataField = 'Missing_Counter'
      DataBinding.DataSource = dsWorkOrder
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Height = 66
      Width = 228
    end
    object cxLabel7: TcxLabel
      Left = 398
      Top = 78
      Caption = 'Category'
      Style.TextColor = clDefault
      Transparent = True
    end
    object edCategory: TcxDBTextEdit
      Left = 453
      Top = 77
      DataBinding.DataField = 'Missing_Category'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
      Width = 172
    end
    object edtMissingMainDept: TcxDBLookupComboBox
      Left = 453
      Top = 23
      DataBinding.DataField = 'Missing_MainDept'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListOptions.SyncMode = True
      Properties.ListSource = dsErrorDepts
      StyleDisabled.TextColor = clWindowText
      TabOrder = 24
      Width = 172
    end
    object edtMissingSubDept: TcxDBLookupComboBox
      Left = 453
      Top = 50
      DataBinding.DataField = 'Missing_SubDept'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListOptions.SyncMode = True
      Properties.ListSource = dsErrorSubDepts
      StyleDisabled.TextColor = clWindowText
      TabOrder = 25
      Width = 172
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 702
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitLeft = 248
    ExplicitTop = 8
    ExplicitWidth = 185
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 120
      Height = 39
      Align = alLeft
      ButtonHeight = 40
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmWorkorder.imgList
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Width = 9
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 9
        Top = 0
        Action = acSave
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 48
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton1: TToolButton
        Left = 87
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 13
        Style = tbsSeparator
      end
    end
  end
  object alDB: TActionList
    Images = dmWorkorder.imgList
    OnUpdate = alDBUpdate
    Left = 409
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 15
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 14
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      Enabled = False
      ImageIndex = 9
    end
  end
  object datWorkOrder: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    BeforePost = datWorkOrderBeforePost
    CommandText = 'SELECT *'#13#10'FROM WorkOrder'#13#10'WHERE WONum = :WONum'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 376
    Top = 103
  end
  object dsWorkOrder: TDataSource
    DataSet = datWorkOrder
    Left = 448
    Top = 103
  end
  object qryJobInfo: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.Part)' +
      ' = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS ' +
      'VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',JD.Contractor'#13#10#9',J' +
      'D.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Lot_' +
      'Num'#13#10#9',JD.Street_Name'#13#10#9',JD.Closed_by_Delivery'#13#10#9',JD.Closed_by_C' +
      'abInstall'#13#10#9',JD.Punch_Mfg_CompleteDate'#13#10#9',JD.Role_CustomerServic' +
      'e'#13#10#9',JD.Shipped'#13#10#9',CTL.Street_Num'#13#10#9',CTL.SuitePOBox'#13#10'FROM PCJobD' +
      'ata JD'#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10'WHE' +
      'RE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 376
    Top = 57
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 449
    Top = 57
  end
  object qryGetDPCommitDate: TADODataSet
    Connection = dmWorkorder.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @DATE DATETIME = :CommitDate'#13#10#13#10'SELECT MAX(CalendarDays)' +
      ' AS CalendarDays'#13#10'FROM'#13#10#9'(SELECT TOP 3 CalendarDays '#13#10#9' FROM Cal' +
      'endar '#13#10#9' WHERE ((OfficeWorkDays like '#39'Workday'#39') '#13#10#9#9'OR (OfficeW' +
      'orkdays like '#39'Closure'#39')) '#13#10#9#9'AND CalendarDays >= @DATE) DT'
    Parameters = <
      item
        Name = 'CommitDate'
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end>
    Left = 536
    Top = 87
  end
  object qryErrorDepts: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DeptID, Description '#13#10'FROM ErrorDepartments '#13#10'ORDER BY De' +
      'scription'
    Parameters = <>
    Left = 360
    Top = 401
  end
  object dsErrorDepts: TDataSource
    DataSet = qryErrorDepts
    Left = 360
    Top = 449
  end
  object qryErrorSubDepts: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DeptID, Description '#13#10'FROM ErrorSubDepartments'#13#10'WHERE Dep' +
      'tID = :DeptID'#13#10'ORDER BY Description'
    DataSource = dsErrorDepts
    IndexFieldNames = 'DeptID'
    MasterFields = 'DeptID'
    Parameters = <
      item
        Name = 'DeptID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 416
    Top = 401
  end
  object dsErrorSubDepts: TDataSource
    DataSet = qryErrorSubDepts
    Left = 416
    Top = 449
  end
end
