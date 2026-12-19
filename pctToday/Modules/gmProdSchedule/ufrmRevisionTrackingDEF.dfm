object frmRevisionTrackingDEF: TfrmRevisionTrackingDEF
  Left = 0
  Top = 0
  Caption = 'Project Revision Tracking DEF'
  ClientHeight = 573
  ClientWidth = 513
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 513
    Height = 151
    Align = alTop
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
    TabOrder = 0
    object lblContractor: TcxLabel
      Left = 79
      Top = 25
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 140
    end
    object edtContractor: TcxDBTextEdit
      Left = 146
      Top = 24
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsProjectInfo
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
      TabOrder = 1
      Width = 190
    end
    object lblJobName: TcxLabel
      Left = 83
      Top = 54
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 140
    end
    object edJobName: TcxDBTextEdit
      Left = 146
      Top = 53
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsProjectInfo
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
      TabOrder = 3
      Width = 190
    end
    object cxLabel2: TcxLabel
      Left = 107
      Top = 83
      Caption = 'Stage'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 140
    end
    object edtStage: TcxDBTextEdit
      Left = 146
      Top = 82
      TabStop = False
      DataBinding.DataField = 'Stage'
      DataBinding.DataSource = dsProjectInfo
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
      TabOrder = 5
      Width = 190
    end
    object cxLabel40: TcxLabel
      Left = 64
      Top = 112
      Caption = 'Project Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edtProjectName: TcxDBTextEdit
      Left = 146
      Top = 111
      TabStop = False
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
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
      TabOrder = 7
      Width = 190
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 192
    Width = 513
    Height = 381
    Align = alClient
    Buttons = []
    Caption = 'New Category Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 509
    ExplicitHeight = 380
    object Label3: TLabel
      Left = 92
      Top = 28
      Width = 48
      Height = 15
      Alignment = taRightJustify
      Caption = 'Category'
    end
    object Label4: TLabel
      Left = 114
      Top = 57
      Width = 26
      Height = 15
      Alignment = taRightJustify
      Caption = 'Rev#'
    end
    object Label5: TLabel
      Left = 108
      Top = 276
      Width = 32
      Height = 15
      Alignment = taRightJustify
      Caption = 'Status'
    end
    object Label6: TLabel
      Left = 73
      Top = 311
      Width = 67
      Height = 15
      Alignment = taRightJustify
      Caption = 'Logged Date'
      FocusControl = edtLoggedDate
    end
    object Label7: TLabel
      Left = 84
      Top = 340
      Width = 56
      Height = 15
      Alignment = taRightJustify
      Caption = 'Logged By'
      FocusControl = edtLoggedBy
    end
    object Label8: TLabel
      Left = 17
      Top = 83
      Width = 123
      Height = 15
      Alignment = taRightJustify
      Caption = 'Description of Changes'
    end
    object Label9: TLabel
      Left = 18
      Top = 181
      Width = 122
      Height = 15
      Alignment = taRightJustify
      Caption = 'Const. Rev Applied Too'
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 146
      Top = 308
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsTracking
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 121
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 146
      Top = 337
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsTracking
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object cbCategoryID: TcxDBLookupComboBox
      Left = 146
      Top = 25
      DataBinding.DataField = 'CategoryID'
      DataBinding.DataSource = dsTracking
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCategories
      TabOrder = 2
      Width = 190
    end
    object cbRevisionStatusID: TcxDBLookupComboBox
      Left = 146
      Top = 273
      DataBinding.DataField = 'RevisionStatusID'
      DataBinding.DataSource = dsTracking
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsStatus
      TabOrder = 3
      Width = 190
    end
    object mRevisionChanges: TcxDBMemo
      Left = 146
      Top = 83
      DataBinding.DataField = 'RevisionChanges'
      DataBinding.DataSource = dsTracking
      TabOrder = 4
      Height = 89
      Width = 287
    end
    object mAppliedToo: TcxDBMemo
      Left = 146
      Top = 178
      DataBinding.DataField = 'AppliedToo'
      DataBinding.DataSource = dsTracking
      TabOrder = 5
      Height = 89
      Width = 287
    end
    object edtRevision: TcxDBCurrencyEdit
      Left = 146
      Top = 54
      DataBinding.DataField = 'Revision'
      DataBinding.DataSource = dsTracking
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 85
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 513
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 142
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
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
    end
  end
  object datTracking: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    AfterOpen = datTrackingAfterOpen
    BeforePost = datTrackingBeforePost
    OnNewRecord = datTrackingNewRecord
    CommandText = 
      'SELECT JobID'#13#10#9',ProductLineID'#13#10#9',CategoryID'#13#10#9',Revision'#13#10#9',Revis' +
      'ionStatusID'#13#10#9',LoggedDate'#13#10#9',LoggedBy'#13#10#9',RevisionChanges'#13#10#9',Appl' +
      'iedToo'#13#10'FROM ProjectRevisions'#13#10'WHERE JobID = :JobID AND'#13#10#9'Produc' +
      'tLineID = :ProductLineID AND'#13#10#9'CategoryID = :CategoryID AND'#13#10#9'Re' +
      'vision = :Revision'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'CategoryID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'Revision'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 264
    Top = 360
  end
  object dsTracking: TDataSource
    DataSet = datTracking
    Left = 296
    Top = 360
  end
  object alDB: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = alDBUpdate
    Left = 312
    Top = 96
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      Hint = 'New Revision'
      ImageIndex = 35
      OnExecute = acNewExecute
    end
  end
  object qryProjectInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Job_Name'#13#10#9',CASE ' +
      #13#10#9#9'WHEN Shipped IS NOT NULL THEN '#39'6 - Shipped'#39#13#10#9#9'WHEN Finalize' +
      'd_Sales IS NOT NULL THEN '#39'5 - Manufacturing'#39#13#10#9#9'WHEN Green_Folde' +
      'r_Completed IS NOT NULL THEN '#39'4 - Green Folder Complete'#39#13#10#9#9'WHEN' +
      ' pd_POApproval IS NULL AND Final_Field_Measure IS NULL THEN '#39'3 -' +
      ' Order Processing'#39#13#10#9#9'WHEN pd_ConstructionReleaseDate IS NOT NUL' +
      'L THEN '#39'2 - Released'#39#13#10#9#9'WHEN pd_ConstructionReleaseDate IS NULL' +
      ' THEN '#39'1 - Unreleased'#39#13#10#9'ELSE '#39'No Stage'#39' END AS Stage'#13#10#9',PP.Proj' +
      'ectName'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlog CTL ON CTL' +
      '.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = ' +
      'JD.ProjectID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = PP.Builder' +
      'ID'#13#10#9'LEFT OUTER JOIN Production_Process PR ON PR.JobID = JD.ID'#13#10 +
      'WHERE JD.ID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 224
    Top = 80
  end
  object qryCategories: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM ProjectRevisionCategories'#13#10'WHERE ProductLineID = ' +
      ':ProductLineID'#13#10'ORDER BY Sequence'
    Parameters = <
      item
        Name = 'ProductLineID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 368
    Top = 216
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 224
    Top = 112
  end
  object dsCategories: TDataSource
    DataSet = qryCategories
    Left = 408
    Top = 224
  end
  object qryStatus: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProjectRevisionStatus'
    Parameters = <>
    Left = 304
    Top = 432
  end
  object dsStatus: TDataSource
    DataSet = qryStatus
    Left = 336
    Top = 432
  end
  object qryAlreadyExists: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS RevisionCount'#13#10'FROM ProjectRevisions'#13#10'WHERE '#13 +
      #10#9' JobID = :JobID AND'#13#10#9' ProductLineID = :ProductLineID AND'#13#10#9' C' +
      'ategoryID = :CategoryID AND'#13#10#9' Revision = :Revision'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'CategoryID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'Revision'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 408
    Top = 480
  end
end
