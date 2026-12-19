object frmPlanLotInfo: TfrmPlanLotInfo
  Left = 0
  Top = 0
  Caption = 'Plan & Lot Info'
  ClientHeight = 502
  ClientWidth = 392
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
    Width = 392
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentColor = False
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
        Left = 47
        Top = 0
        Action = acCancel
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 392
    Height = 323
    Align = alTop
    Buttons = []
    Caption = 'Plan & Lot Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel44: TcxLabel
      Left = 67
      Top = 25
      Caption = 'Building #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 125
    end
    object cxLabel4: TcxLabel
      Left = 94
      Top = 54
      Caption = 'Lot #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 125
    end
    object edLotNum: TcxDBTextEdit
      Left = 131
      Top = 53
      DataBinding.DataField = 'Lot_Num'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 110
    end
    object cxLabel1: TcxLabel
      Left = 98
      Top = 83
      Caption = 'Plan'
      TabOrder = 10
    end
    object cxLabel51: TcxLabel
      Left = 73
      Top = 170
      Caption = 'Elevation'
      TabOrder = 11
    end
    object edElevation: TcxDBTextEdit
      Left = 131
      Top = 169
      DataBinding.DataField = 'Elevation'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 110
    end
    object cxLabel52: TcxLabel
      Left = 61
      Top = 199
      Caption = 'Arc. Layout'
      TabOrder = 12
    end
    object cxLabel53: TcxLabel
      Left = 59
      Top = 228
      Caption = 'Garage Loc.'
      TabOrder = 13
    end
    object cxLabel48: TcxLabel
      Left = 72
      Top = 257
      Caption = 'Unit Type'
      TabOrder = 14
    end
    object edtUnitType: TcxDBTextEdit
      Left = 131
      Top = 256
      DataBinding.DataField = 'UnitType'
      DataBinding.DataSource = dsProductionInfo
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 110
    end
    object cbArchitecturalLayout: TcxDBComboBox
      Left = 131
      Top = 198
      DataBinding.DataField = 'ArchitecturalLayout'
      DataBinding.DataSource = dsProductionInfo
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Standard'
        'Reverse')
      Properties.OnChange = cbLayoutPropertiesChange
      TabOrder = 8
      Width = 110
    end
    object cbPlanID: TcxDBLookupComboBox
      Left = 131
      Top = 82
      DataBinding.DataField = 'PlanID'
      DataBinding.DataSource = dsProductionInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Plan'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPlans
      Properties.OnChange = cbPlanIDPropertiesChange
      TabOrder = 4
      Width = 110
    end
    object cxLabel6: TcxLabel
      Left = 63
      Top = 112
      Caption = 'Plan Name'
      TabOrder = 15
    end
    object cxLabel7: TcxLabel
      Left = 1
      Top = 141
      Caption = '# of Structural Options'
      TabOrder = 16
    end
    object edtPlanName: TcxDBTextEdit
      Left = 131
      Top = 111
      DataBinding.DataField = 'PlanName'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 110
    end
    object edtStructuralOptions: TcxDBTextEdit
      Left = 131
      Top = 140
      DataBinding.DataField = 'StructuralOptions'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 110
    end
    object edtBuildingNumber: TcxDBTextEdit
      Left = 131
      Top = 21
      DataBinding.DataField = 'BuildingNumber'
      DataBinding.DataSource = dsProductionInfo
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 110
    end
    object edtGarageLocation: TcxDBTextEdit
      Left = 131
      Top = 227
      DataBinding.DataField = 'GarageLocation'
      DataBinding.DataSource = dsProductionInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 110
    end
    object cxLabel74: TcxLabel
      Left = 45
      Top = 278
      AutoSize = False
      Caption = 'Accessibility Requirements'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 18
      Height = 34
      Width = 80
      AnchorX = 125
    end
    object cbAccessibilityRequirements: TcxDBImageComboBox
      Left = 131
      Top = 285
      DataBinding.DataField = 'AccessibilityRequirements'
      DataBinding.DataSource = dsProductionInfo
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
        end
        item
        end>
      TabOrder = 19
      Width = 110
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 364
    Width = 392
    Height = 138
    Align = alClient
    Buttons = []
    Caption = 'Last Revision'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel2: TcxLabel
      Left = 39
      Top = 101
      Caption = 'Date'
      TabOrder = 0
    end
    object cxLabel3: TcxLabel
      Left = 4
      Top = 23
      Caption = 'Comments'
      TabOrder = 1
    end
    object cxLabel5: TcxLabel
      Left = 202
      Top = 101
      Caption = 'By'
      TabOrder = 2
    end
    object mRevisionComments: TcxDBMemo
      Left = 73
      Top = 22
      DataBinding.DataField = 'RevisionComments'
      DataBinding.DataSource = dsProductionInfo
      Properties.OnChange = mRevisionCommentsPropertiesChange
      TabOrder = 3
      Height = 73
      Width = 232
    end
    object edtRevisionDate: TcxDBDateEdit
      Left = 73
      Top = 101
      DataBinding.DataField = 'RevisionDate'
      DataBinding.DataSource = dsProductionInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 84
    end
    object edtRevisionBy: TcxDBTextEdit
      Left = 225
      Top = 101
      DataBinding.DataField = 'RevisionBy'
      DataBinding.DataSource = dsProductionInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 80
    end
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 136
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
  object datProductionInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datProductionInfoBeforePost
    OnNewRecord = datProductionInfoNewRecord
    CommandText = 
      'SELECT'#13#10#9'JobID'#13#10#9',BuildingNumber'#13#10#9',ArchitecturalLayout'#13#10#9',Garag' +
      'eLocation'#13#10#9',PlanName'#13#10#9',UnitType'#13#10#9',PlanID'#13#10#9',RevisionDate'#13#10#9',R' +
      'evisionBy'#13#10#9',RevisionComments'#13#10#9',AccessibilityRequirements'#13#10'FROM' +
      ' PCProductionData'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 296
    Top = 65
  end
  object dsProductionInfo: TDataSource
    DataSet = datProductionInfo
    Left = 296
    Top = 113
  end
  object datJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datJobInfoBeforePost
    CommandText = 
      'SELECT ID'#13#10#9',Lot_Num'#13#10#9',pd_Plan'#13#10#9',Elevation'#13#10#9',ProjectID'#13#10#9',Lay' +
      'out'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 296
    Top = 169
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 296
    Top = 225
  end
  object qryPlans: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProjectPlans'#13#10'WHERE ProjectID = :ProjectID'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 33
      end>
    Left = 32
    Top = 89
  end
  object dsPlans: TDataSource
    DataSet = qryPlans
    Left = 32
    Top = 145
  end
  object qryPlanInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProjectPlans'#13#10'WHERE ID = :PlanID'
    Parameters = <
      item
        Name = 'PlanID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 288
    Top = 297
  end
  object dsPlanInfo: TDataSource
    DataSet = qryPlanInfo
    Left = 288
    Top = 344
  end
  object qryGarageLayOut: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ARCLAYOUT VARCHAR(10) = :Layout'#13#10#13#10'SELECT CASE '#13#10#9#9'WHEN' +
      ' @ARCLAYOUT = '#39'Standard'#39' THEN StandardGarageLocation '#13#10#9#9'WHEN @A' +
      'RCLAYOUT = '#39'Reverse'#39' THEN ReverseGarageLocation '#13#10#9'END AS Garage' +
      'Location'#13#10'FROM ProjectPlans'#13#10'WHERE ProjectID = :ProjectID AND ID' +
      ' = :PlanID'#13#10
    Parameters = <
      item
        Name = 'Layout'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'ProjectID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'PlanID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 112
    Top = 385
  end
end
