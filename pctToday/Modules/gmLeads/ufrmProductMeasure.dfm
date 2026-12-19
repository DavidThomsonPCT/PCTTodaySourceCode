object frmProductMeasure: TfrmProductMeasure
  Left = 0
  Top = 0
  Caption = 'Sales Measures'
  ClientHeight = 247
  ClientWidth = 643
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
    Width = 643
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 200
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmProductLines.imgLstNavButtons
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 41
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 82
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnSilver: TToolButton
        Left = 90
        Top = 0
        Caption = 'btnSilver'
        ImageIndex = 18
        Style = tbsCheck
        Visible = False
      end
      object ToolButton4: TToolButton
        Left = 131
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
        Visible = False
      end
      object btnGold: TToolButton
        Left = 139
        Top = 0
        Caption = 'Gold'
        ImageIndex = 11
        Style = tbsCheck
        OnClick = btnGoldClick
      end
    end
  end
  object pnlProductLine: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 643
    Height = 206
    Align = alClient
    Buttons = []
    Caption = 'ProductLine'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label5: TLabel
      Left = 67
      Top = 26
      Width = 167
      Height = 15
      Alignment = taRightJustify
      Caption = 'Measure Requested Date (Sales)'
    end
    object Label6: TLabel
      Left = 36
      Top = 56
      Width = 199
      Height = 15
      Alignment = taRightJustify
      Caption = 'Measure Scheduled Date (Operations)'
    end
    object Label7: TLabel
      Left = 86
      Top = 85
      Width = 148
      Height = 15
      Alignment = taRightJustify
      Caption = 'Measured Date (Operations)'
    end
    object Label8: TLabel
      Left = 87
      Top = 143
      Width = 147
      Height = 15
      Alignment = taRightJustify
      Caption = 'Sales Issues Resolved (Sales)'
    end
    object Label1: TLabel
      Left = 47
      Top = 114
      Width = 187
      Height = 15
      Alignment = taRightJustify
      Caption = 'All Issues Entered Date (Operations)'
    end
    object Label2: TLabel
      Left = 47
      Top = 172
      Width = 188
      Height = 15
      Alignment = taRightJustify
      Caption = 'Approved for Finalized (Operations)'
    end
    object edtRequestDate: TcxDBDateEdit
      Left = 241
      Top = 24
      DataBinding.DataField = 'MeasureRequestDate'
      DataBinding.DataSource = dsMeasure
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtRequestDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 83
    end
    object cxLabel37: TcxLabel
      Left = 348
      Top = 141
      Caption = 'By'
      StyleDisabled.TextColor = clWindowText
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 11
      AnchorX = 365
    end
    object edtRequestBy: TcxDBTextEdit
      Left = 371
      Top = 24
      DataBinding.DataField = 'MeasureRequestBy'
      DataBinding.DataSource = dsMeasure
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 71
    end
    object edtScheduleDate: TcxDBDateEdit
      Left = 241
      Top = 53
      DataBinding.DataField = 'MeasureScheduleDate'
      DataBinding.DataSource = dsMeasure
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtScheduleDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 83
    end
    object cxLabel38: TcxLabel
      Left = 348
      Top = 24
      Caption = 'By'
      StyleDisabled.TextColor = clWindowText
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      AnchorX = 365
    end
    object edtScheduleBy: TcxDBTextEdit
      Left = 371
      Top = 53
      DataBinding.DataField = 'MeasureScheduleBy'
      DataBinding.DataSource = dsMeasure
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 71
    end
    object edtMeasuredDate: TcxDBDateEdit
      Left = 240
      Top = 82
      DataBinding.DataField = 'MeasuredDate'
      DataBinding.DataSource = dsMeasure
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtMeasuredDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 83
    end
    object cxLabel39: TcxLabel
      Left = 348
      Top = 54
      Caption = 'By'
      StyleDisabled.TextColor = clWindowText
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 13
      AnchorX = 365
    end
    object edtMeasuredBy: TcxDBTextEdit
      Left = 371
      Top = 82
      DataBinding.DataField = 'MeasuredBy'
      DataBinding.DataSource = dsMeasure
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 71
    end
    object edtCompleteDate: TcxDBDateEdit
      Left = 240
      Top = 140
      DataBinding.DataField = 'MeasureCompleteDate'
      DataBinding.DataSource = dsMeasure
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtCompleteDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 83
    end
    object cxLabel40: TcxLabel
      Left = 348
      Top = 83
      Caption = 'By'
      StyleDisabled.TextColor = clWindowText
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 365
    end
    object edtCompleteBy: TcxDBTextEdit
      Left = 371
      Top = 140
      DataBinding.DataField = 'MeasureCompleteBy'
      DataBinding.DataSource = dsMeasure
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 71
    end
    object btnIssues: TButton
      Left = 465
      Top = 100
      Width = 116
      Height = 25
      Caption = 'Measure Issues (00)'
      TabOrder = 10
      OnClick = btnIssuesClick
    end
    object edtMeasureIssuesEnteredDate: TcxDBDateEdit
      Left = 240
      Top = 111
      DataBinding.DataField = 'MeasureIssuesEnteredDate'
      DataBinding.DataSource = dsMeasure
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtMeasureIssuesEnteredDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 83
    end
    object cxLabel1: TcxLabel
      Left = 348
      Top = 112
      Caption = 'By'
      StyleDisabled.TextColor = clWindowText
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 365
    end
    object edtMeasureIssuesEnteredBy: TcxDBTextEdit
      Left = 371
      Top = 111
      DataBinding.DataField = 'MeasureIssuesEnteredBy'
      DataBinding.DataSource = dsMeasure
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 71
    end
    object edtMeasureFinalizedDate: TcxDBDateEdit
      Left = 241
      Top = 169
      DataBinding.DataField = 'MeasureFinalizedDate'
      DataBinding.DataSource = dsMeasure
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtMeasureFinalizedDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 83
    end
    object cxLabel2: TcxLabel
      Left = 348
      Top = 170
      Caption = 'By'
      StyleDisabled.TextColor = clWindowText
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 17
      AnchorX = 365
    end
    object edtMeasureFinalizedBy: TcxDBTextEdit
      Left = 371
      Top = 169
      DataBinding.DataField = 'MeasureFinalizedBy'
      DataBinding.DataSource = dsMeasure
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 71
    end
  end
  object datAppliance: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',MeasureRequestDate'#13#10#9',MeasureRequestBy'#13#10#9',Measur' +
      'eScheduleDate'#13#10#9',MeasureScheduleBy'#13#10#9',MeasuredDate'#13#10#9',MeasuredBy' +
      #13#10#9',MeasureIssuesEnteredDate'#13#10#9',MeasureIssuesEnteredBy'#13#10#9',Measur' +
      'eCompleteDate'#13#10#9',MeasureCompleteBy'#13#10#9',MeasureFinalizedDate'#13#10#9',Me' +
      'asureFinalizedBy'#13#10#9',2 AS ProductLineID'#13#10'FROM Appliance_Jobs'#13#10'WHE' +
      'RE ID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 281
    Top = 6
  end
  object dsMeasure: TDataSource
    DataSet = datAppliance
    Left = 489
    Top = 94
  end
  object ActionList1: TActionList
    Images = dmProductLines.imgLstNavButtons
    OnUpdate = ActionList1Update
    Left = 224
    Top = 8
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 10
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 9
      OnExecute = acCancelExecute
    end
  end
  object datCounterTop: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',MeasureRequestDate'#13#10#9',MeasureRequestBy'#13#10#9',Measur' +
      'eScheduleDate'#13#10#9',MeasureScheduleBy'#13#10#9',MeasuredDate'#13#10#9',MeasuredBy' +
      #13#10#9',MeasureIssuesEnteredDate'#13#10#9',MeasureIssuesEnteredBy'#13#10#9',Measur' +
      'eCompleteDate'#13#10#9',MeasureCompleteBy'#13#10#9',MeasureFinalizedDate'#13#10#9',Me' +
      'asureFinalizedBy'#13#10#9',3 AS ProductLineID'#13#10'FROM CounterTop_Jobs'#13#10'WH' +
      'ERE ID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 313
    Top = 6
  end
  object datFloor: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',MeasureRequestDate'#13#10#9',MeasureRequestBy'#13#10#9',Measur' +
      'eScheduleDate'#13#10#9',MeasureScheduleBy'#13#10#9',MeasuredDate'#13#10#9',MeasuredBy' +
      #13#10#9',MeasureIssuesEnteredDate'#13#10#9',MeasureIssuesEnteredBy'#13#10#9',Measur' +
      'eCompleteDate'#13#10#9',MeasureCompleteBy'#13#10#9',MeasureFinalizedDate'#13#10#9',Me' +
      'asureFinalizedBy'#13#10#9',4 AS ProductLineID'#13#10'FROM Floor_Jobs'#13#10'WHERE I' +
      'D = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 345
    Top = 6
  end
  object datTile: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',MeasureRequestDate'#13#10#9',MeasureRequestBy'#13#10#9',Measur' +
      'eScheduleDate'#13#10#9',MeasureScheduleBy'#13#10#9',MeasuredDate'#13#10#9',MeasuredBy' +
      #13#10#9',MeasureIssuesEnteredDate'#13#10#9',MeasureIssuesEnteredBy'#13#10#9',Measur' +
      'eCompleteDate'#13#10#9',MeasureCompleteBy'#13#10#9',MeasureFinalizedDate'#13#10#9',Me' +
      'asureFinalizedBy'#13#10#9',5 AS ProductLineID'#13#10'FROM Tile_Jobs'#13#10'WHERE ID' +
      ' = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 369
    Top = 6
  end
  object datWood: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',MeasureRequestDate'#13#10#9',MeasureRequestBy'#13#10#9',Measur' +
      'eScheduleDate'#13#10#9',MeasureScheduleBy'#13#10#9',MeasuredDate'#13#10#9',MeasuredBy' +
      #13#10#9',MeasureIssuesEnteredDate'#13#10#9',MeasureIssuesEnteredBy'#13#10#9',Measur' +
      'eCompleteDate'#13#10#9',MeasureCompleteBy'#13#10#9',MeasureFinalizedDate'#13#10#9',Me' +
      'asureFinalizedBy'#13#10#9',6 AS ProductLineID'#13#10'FROM Wood_Jobs'#13#10'WHERE ID' +
      ' = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 409
    Top = 6
  end
  object datCarpet: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',MeasureRequestDate'#13#10#9',MeasureRequestBy'#13#10#9',Measur' +
      'eScheduleDate'#13#10#9',MeasureScheduleBy'#13#10#9',MeasuredDate'#13#10#9',MeasuredBy' +
      #13#10#9',MeasureIssuesEnteredDate'#13#10#9',MeasureIssuesEnteredBy'#13#10#9',Measur' +
      'eCompleteDate'#13#10#9',MeasureCompleteBy'#13#10#9',MeasureFinalizedDate'#13#10#9',Me' +
      'asureFinalizedBy'#13#10#9',7 AS ProductLineID'#13#10'FROM Carpet_Jobs'#13#10'WHERE ' +
      'ID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 441
    Top = 6
  end
  object datWindow: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',MeasureRequestDate'#13#10#9',MeasureRequestBy'#13#10#9',Measur' +
      'eScheduleDate'#13#10#9',MeasureScheduleBy'#13#10#9',MeasuredDate'#13#10#9',MeasuredBy' +
      #13#10#9',MeasureIssuesEnteredDate'#13#10#9',MeasureIssuesEnteredBy'#13#10#9',Measur' +
      'eCompleteDate'#13#10#9',MeasureCompleteBy'#13#10#9',MeasureFinalizedDate'#13#10#9',Me' +
      'asureFinalizedBy'#13#10#9',8 AS ProductLineID'#13#10'FROM Window_Jobs'#13#10'WHERE ' +
      'ID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 473
    Top = 6
  end
  object datDesign: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',MeasureRequestDate'#13#10#9',MeasureRequestBy'#13#10#9',Measur' +
      'eScheduleDate'#13#10#9',MeasureScheduleBy'#13#10#9',MeasuredDate'#13#10#9',MeasuredBy' +
      #13#10#9',MeasureIssuesEnteredDate'#13#10#9',MeasureIssuesEnteredBy'#13#10#9',Measur' +
      'eCompleteDate'#13#10#9',MeasureCompleteBy'#13#10#9',MeasureFinalizedDate'#13#10#9',Me' +
      'asureFinalizedBy'#13#10#9',9 AS ProductLineID'#13#10'FROM Design_Jobs'#13#10'WHERE ' +
      'ID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 505
    Top = 6
  end
  object qryTotalIssues: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(ID) AS TotalIssues'#13#10'FROM ProductMeasureIssues'#13#10'WHER' +
      'E ProductID = :ProductID'#13#10#9'AND ProductLineID = :ProductLineID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 488
    Top = 65
  end
  object qrySalesOperations: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT ISNULL(AllowOperations,0) AS AllowOperations'#13#10#9',ISNULL(Al' +
      'lowSales,0) AS AllowSales'#13#10'FROM gasBinder.dbo.Users'#13#10'WHERE UserI' +
      'D = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 528
    Top = 1
  end
  object qryAllowMeasure: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT ISNULL(AllowMeasure,0) AS AllowMeasure'#13#10'FROM gasBinder.db' +
      'o.Users'#13#10'WHERE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 504
    Top = 185
  end
end
