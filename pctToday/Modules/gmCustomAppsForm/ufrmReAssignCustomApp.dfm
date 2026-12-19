object frmReAssignCustomApp: TfrmReAssignCustomApp
  Left = 0
  Top = 0
  Caption = 'Reassign to Job#'
  ClientHeight = 266
  ClientWidth = 739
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
    Width = 739
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 98
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCustomAppsForm.imgList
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
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
      object ToolButton4: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 98
    Width = 739
    Height = 168
    Align = alClient
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 747
    ExplicitHeight = 169
    object lblPlannedInstall: TLabel
      Left = 22
      Top = 83
      Width = 77
      Height = 15
      Caption = 'Planned Install'
    end
    object lblBidLF: TLabel
      Left = 11
      Top = 112
      Width = 88
      Height = 15
      Alignment = taRightJustify
      Caption = 'Planned Delivery'
      WordWrap = True
    end
    object lblFinalDate: TLabel
      Left = 532
      Top = 80
      Width = 73
      Height = 15
      Caption = 'Finalized Date'
    end
    object lblFinalAmount: TLabel
      Left = 513
      Top = 109
      Width = 93
      Height = 15
      Caption = 'Finalized Amount'
    end
    object lblFinalLF: TLabel
      Left = 545
      Top = 138
      Width = 61
      Height = 15
      Caption = 'Finalized LF'
    end
    object lblJobnum: TcxLabel
      Left = 67
      Top = 24
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblPart: TcxLabel
      Left = 190
      Top = 23
      Caption = 'Part'
    end
    object lblSalesRep: TcxLabel
      Left = 284
      Top = 23
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edtSalesRep: TcxDBTextEdit
      Left = 343
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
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
      Width = 37
    end
    object lblContractor: TcxLabel
      Left = 38
      Top = 52
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edtContractor: TcxDBTextEdit
      Left = 105
      Top = 51
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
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
      Width = 275
    end
    object lblJobName: TcxLabel
      Left = 424
      Top = 24
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edtJobName: TcxDBTextEdit
      Left = 487
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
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
      Width = 225
    end
    object edtFinalizedDate: TcxDBDateEdit
      Left = 612
      Top = 77
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 100
    end
    object edtFinalizedAmount: TcxDBCurrencyEdit
      Left = 612
      Top = 106
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 100
    end
    object lblJobLocation: TcxLabel
      Left = 407
      Top = 49
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 487
      Top = 48
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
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
      TabOrder = 11
      Width = 225
    end
    object edtFinalizedLF: TcxDBTextEdit
      Left = 612
      Top = 135
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dsJobInfo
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
      TabOrder = 12
      Width = 100
    end
    object edtPlannedInstall: TcxDBDateEdit
      Left = 105
      Top = 80
      TabStop = False
      DataBinding.DataField = 'Planned_Install_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 100
    end
    object edtPlannedDelivery: TcxDBDateEdit
      Left = 105
      Top = 109
      TabStop = False
      DataBinding.DataField = 'Planned_Shipped_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 100
    end
    object edtJobNum: TcxDBTextEdit
      Left = 105
      Top = 22
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 67
    end
    object edtPart: TcxDBTextEdit
      Left = 221
      Top = 22
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 48
    end
  end
  object pnlFindJob: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 739
    Height = 57
    Align = alTop
    Buttons = []
    Caption = 'Find Job'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 743
    object Label1: TLabel
      Left = 16
      Top = 26
      Width = 28
      Height = 15
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 136
      Top = 26
      Width = 21
      Height = 15
      Caption = 'Part'
    end
    object edtFindJobNum: TcxCurrencyEdit
      Tag = 5
      Left = 50
      Top = 23
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 0
      OnEnter = edtFindJobNumEnter
      OnExit = edtFindJobNumExit
      OnKeyDown = edtFindJobNumKeyDown
      Width = 65
    end
    object cbParts: TcxComboBox
      Left = 163
      Top = 23
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.ImmediateDropDownWhenActivated = True
      Properties.PopupAlignment = taCenter
      Properties.OnCloseUp = cbPartsPropertiesCloseUp
      TabOrder = 1
      Width = 64
    end
    object btnReassign: TButton
      Left = 448
      Top = 23
      Width = 75
      Height = 24
      Caption = 'Reassign'
      TabOrder = 2
      OnClick = btnReassignClick
    end
  end
  object ActionList1: TActionList
    Images = dmCustomAppsForm.imgList
    OnUpdate = ActionList1Update
    Left = 368
    Top = 16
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
  object qryJobInfo: TADODataSet
    Connection = dmCustomAppsForm.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part '#13#10#9',JD.Sales_Initial'#13#10#9',' +
      'JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Pla' +
      'nned_Install_Date'#13#10#9',JD.Planned_Shipped_Date'#13#10#9',JD.Finalized_Sal' +
      'es'#13#10#9',JD.Finalized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10'FROM PCJobD' +
      'ata JD'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'#13 +
      #10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 392
    Top = 176
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 424
    Top = 176
  end
  object qryJobsFound: TADODataSet
    Connection = dmCustomAppsForm.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(ID) AS Matches '#13#10'FROM PCJobData '#13#10'WHERE JobNum = :J' +
      'obNum'#13#10
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    Left = 568
    Top = 160
  end
  object qryGetJobPartID: TADODataSet
    Connection = dmCustomAppsForm.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID '#13#10'FROM PCJobData '#13#10'WHERE JobNum = :JobNum AND Part = :' +
      'Part'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end
      item
        Name = 'Part'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Prepared = True
    Left = 600
    Top = 160
  end
  object qryGetJobID: TADODataSet
    Connection = dmCustomAppsForm.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT ID '#13#10'FROM PCJobData '#13#10'WHERE JobNum = :JobNum'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    Left = 632
    Top = 160
  end
  object qryGetParts: TADODataSet
    Connection = dmCustomAppsForm.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT Part '#13#10'FROM PCJobData '#13#10'WHERE JobNum = :JobNum'#13#10'ORDER BY ' +
      'Part'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    Left = 664
    Top = 160
  end
  object datCustomApp: TADODataSet
    Connection = dmCustomAppsForm.dbMPCS
    CommandText = 
      'SELECT CAID'#13#10#9',Part'#13#10#9',pcJobID'#13#10'FROM CustomApps'#13#10'WHERE CAID = :C' +
      'AID'
    Parameters = <
      item
        Name = 'CAID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 288
    Top = 192
  end
end
