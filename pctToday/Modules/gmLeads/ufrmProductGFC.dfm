object frmProductGFC: TfrmProductGFC
  Left = 0
  Top = 0
  Caption = 'GFC'
  ClientHeight = 160
  ClientWidth = 592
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
    Width = 592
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
        Visible = False
      end
    end
  end
  object pnlProductLine: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 592
    Height = 119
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
    ExplicitWidth = 600
    ExplicitHeight = 120
    object Label5: TLabel
      Left = 79
      Top = 26
      Width = 99
      Height = 15
      Alignment = taRightJustify
      Caption = 'GF Submitted Date'
    end
    object Label8: TLabel
      Left = 74
      Top = 85
      Width = 104
      Height = 15
      Alignment = taRightJustify
      Caption = 'GFC Complete Date'
    end
    object Label1: TLabel
      Left = 61
      Top = 56
      Width = 118
      Height = 15
      Alignment = taRightJustify
      Caption = 'All Issues Entered Date'
    end
    object edtGFCSubmittedDate: TcxDBDateEdit
      Left = 184
      Top = 24
      DataBinding.DataField = 'GFCSubmittedDate'
      DataBinding.DataSource = dsGFC
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtGFCSubmittedDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 83
    end
    object cxLabel37: TcxLabel
      Left = 293
      Top = 83
      Caption = 'By'
      StyleDisabled.TextColor = clWindowText
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 310
    end
    object edtGFCSubmittedBy: TcxDBTextEdit
      Left = 315
      Top = 24
      DataBinding.DataField = 'GFCSubmittedBy'
      DataBinding.DataSource = dsGFC
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 71
    end
    object cxLabel38: TcxLabel
      Left = 292
      Top = 24
      Caption = 'By'
      StyleDisabled.TextColor = clWindowText
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 309
    end
    object edtGFCCompleteDate: TcxDBDateEdit
      Left = 185
      Top = 82
      DataBinding.DataField = 'GFCCompleteDate'
      DataBinding.DataSource = dsGFC
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtGFCCompleteDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 83
    end
    object edtGFCCompleteBy: TcxDBTextEdit
      Left = 316
      Top = 82
      DataBinding.DataField = 'GFCCompleteBy'
      DataBinding.DataSource = dsGFC
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 71
    end
    object btnIssues: TButton
      Left = 411
      Top = 40
      Width = 116
      Height = 25
      Caption = 'GFC Issues (00)'
      TabOrder = 6
      OnClick = btnIssuesClick
    end
    object edtGFCIssuesEnteredDate: TcxDBDateEdit
      Left = 185
      Top = 53
      DataBinding.DataField = 'GFCIssuesEnteredDate'
      DataBinding.DataSource = dsGFC
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtGFCIssuesEnteredDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 83
    end
    object cxLabel1: TcxLabel
      Left = 293
      Top = 54
      Caption = 'By'
      StyleDisabled.TextColor = clWindowText
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 310
    end
    object edtGFCIssuesEnteredBy: TcxDBTextEdit
      Left = 316
      Top = 53
      DataBinding.DataField = 'GFCIssuesEnteredBy'
      DataBinding.DataSource = dsGFC
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 71
    end
  end
  object datAppliance: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',GFCSubmittedDate'#13#10#9',GFCSubmittedBy'#13#10#9',GFCIssuesE' +
      'nteredDate'#13#10#9',GFCIssuesEnteredBy'#13#10#9',GFCCompleteDate'#13#10#9',GFCComple' +
      'teBy'#13#10#9',2 AS ProductLineID'#13#10'FROM Appliance_Jobs'#13#10'WHERE ID = :Pro' +
      'ductID'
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
  object dsGFC: TDataSource
    DataSet = datAppliance
    Left = 513
    Top = 62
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
      'SELECT '#13#10#9'ID'#13#10#9',GFCSubmittedDate'#13#10#9',GFCSubmittedBy'#13#10#9',GFCIssuesE' +
      'nteredDate'#13#10#9',GFCIssuesEnteredBy'#13#10#9',GFCCompleteDate'#13#10#9',GFCComple' +
      'teBy'#13#10#9',3 AS ProductLineID'#13#10'FROM CounterTop_Jobs'#13#10'WHERE ID = :Pr' +
      'oductID'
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
      'SELECT '#13#10#9'ID'#13#10#9',GFCSubmittedDate'#13#10#9',GFCSubmittedBy'#13#10#9',GFCIssuesE' +
      'nteredDate'#13#10#9',GFCIssuesEnteredBy'#13#10#9',GFCCompleteDate'#13#10#9',GFCComple' +
      'teBy'#13#10#9',4 AS ProductLineID'#13#10'FROM Floor_Jobs'#13#10'WHERE ID = :Product' +
      'ID'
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
      'SELECT '#13#10#9'ID'#13#10#9',GFCSubmittedDate'#13#10#9',GFCSubmittedBy'#13#10#9',GFCIssuesE' +
      'nteredDate'#13#10#9',GFCIssuesEnteredBy'#13#10#9',GFCCompleteDate'#13#10#9',GFCComple' +
      'teBy'#13#10#9',5 AS ProductLineID'#13#10'FROM Tile_Jobs'#13#10'WHERE ID = :ProductI' +
      'D'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 377
    Top = 6
  end
  object datWood: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',GFCSubmittedDate'#13#10#9',GFCSubmittedBy'#13#10#9',GFCIssuesE' +
      'nteredDate'#13#10#9',GFCIssuesEnteredBy'#13#10#9',GFCCompleteDate'#13#10#9',GFCComple' +
      'teBy'#13#10#9',6 AS ProductLineID'#13#10'FROM Wood_Jobs'#13#10'WHERE ID = :ProductI' +
      'D'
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
      'SELECT '#13#10#9'ID'#13#10#9',GFCSubmittedDate'#13#10#9',GFCSubmittedBy'#13#10#9',GFCIssuesE' +
      'nteredDate'#13#10#9',GFCIssuesEnteredBy'#13#10#9',GFCCompleteDate'#13#10#9',GFCComple' +
      'teBy'#13#10#9',7 AS ProductLineID'#13#10'FROM Carpet_Jobs'#13#10'WHERE ID = :Produc' +
      'tID'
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
      'SELECT '#13#10#9'ID'#13#10#9',GFCSubmittedDate'#13#10#9',GFCSubmittedBy'#13#10#9',GFCIssuesE' +
      'nteredDate'#13#10#9',GFCIssuesEnteredBy'#13#10#9',GFCCompleteDate'#13#10#9',GFCComple' +
      'teBy'#13#10#9',8 AS ProductLineID'#13#10'FROM Window_Jobs'#13#10'WHERE ID = :Produc' +
      'tID'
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
      'SELECT '#13#10#9'ID'#13#10#9',GFCSubmittedDate'#13#10#9',GFCSubmittedBy'#13#10#9',GFCIssuesE' +
      'nteredDate'#13#10#9',GFCIssuesEnteredBy'#13#10#9',GFCCompleteDate'#13#10#9',GFCComple' +
      'teBy'#13#10#9',9 AS ProductLineID'#13#10'FROM Design_Jobs'#13#10'WHERE ID = :Produc' +
      'tID'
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
      'SELECT COUNT(ID) AS TotalIssues'#13#10'FROM ProductGFCIssues'#13#10'WHERE Pr' +
      'oductID = :ProductID'#13#10#9'AND ProductLineID = :ProductLineID'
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
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 440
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
    Left = 56
    Top = 89
  end
end
