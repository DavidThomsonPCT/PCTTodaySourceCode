inherited frmJobFinishes: TfrmJobFinishes
  Left = 2194
  Top = 399
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Finishes'
  ClientHeight = 449
  ClientWidth = 662
  Position = poOwnerFormCenter
  ExplicitWidth = 670
  ExplicitHeight = 479
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 430
    Width = 662
    ExplicitTop = 430
    ExplicitWidth = 662
  end
  object pnlTop: TPanel [1]
    Left = 0
    Top = 0
    Width = 662
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Color = clBtnFace
      DrawingStyle = dsGradient
      GradientEndColor = clBtnFace
      GradientStartColor = clBtnFace
      Images = dmPartsQtyDataEntry.imgList
      ParentColor = False
      TabOrder = 0
      object sep1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'sep1'
        Style = tbsSeparator
      end
      object btnPostTasks: TToolButton
        Left = 8
        Top = 0
        Action = acPostParts
      end
      object sep2: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'sep2'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnCancelTasks: TToolButton
        Left = 55
        Top = 0
        Action = acCancelParts
      end
    end
  end
  object pnlFinishes: TPanel [2]
    Left = 0
    Top = 41
    Width = 662
    Height = 60
    Align = alTop
    ParentBackground = False
    TabOrder = 2
    object Label39: TLabel
      Left = 19
      Top = 7
      Width = 55
      Height = 13
      Caption = 'Wood Type'
    end
    object Label40: TLabel
      Left = 190
      Top = 7
      Width = 54
      Height = 13
      Caption = 'Finish Type'
    end
    object Label41: TLabel
      Left = 361
      Top = 7
      Width = 55
      Height = 13
      Caption = 'Finish Color'
    end
    object cbFinishType: TcxComboBox
      Left = 190
      Top = 26
      Properties.OnChange = cbFinishTypePropertiesChange
      TabOrder = 1
      Text = '*** Select Finish Type ***'
      Width = 165
    end
    object cbWoodType: TcxComboBox
      Left = 19
      Top = 26
      Properties.OnChange = cbWoodTypePropertiesChange
      TabOrder = 0
      Text = '*** Select Wood Type ***'
      Width = 165
    end
    object cbFinishColor: TcxComboBox
      Left = 361
      Top = 26
      Properties.OnNewLookupDisplayText = cbFinishColorPropertiesNewLookupDisplayText
      TabOrder = 2
      Text = '*** Select Finish Color ***'
      Width = 165
    end
    object btnAdd: TButton
      Left = 544
      Top = 26
      Width = 97
      Height = 22
      Caption = 'Add Finish to Job'
      TabOrder = 3
      OnClick = btnAddClick
    end
    object edtJDFinish: TcxDBTextEdit
      Left = 284
      Top = 4
      DataBinding.DataField = 'Finish_Type'
      DataBinding.DataSource = dsJDFinish
      Enabled = False
      Properties.Alignment.Horz = taRightJustify
      Style.BorderStyle = ebsNone
      TabOrder = 4
      Width = 71
    end
    object edtJDWoodType: TcxDBTextEdit
      Left = 113
      Top = 4
      DataBinding.DataField = 'Wood_Type_Final'
      DataBinding.DataSource = dsJDFinish
      Enabled = False
      Properties.Alignment.Horz = taRightJustify
      Style.BorderStyle = ebsNone
      TabOrder = 5
      Width = 71
    end
  end
  object pnlPartsQty: TPanel [3]
    Left = 0
    Top = 101
    Width = 662
    Height = 329
    Align = alClient
    ParentBackground = False
    TabOrder = 3
    object grdJobFinishes: TcxGrid
      Left = 1
      Top = 1
      Width = 660
      Height = 327
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvJobFinishes: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsJobFinishes
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
        Styles.Header = dmPartsQtyDataEntry.styBold
        object tvJobFinishesJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          Visible = False
        end
        object tvJobFinishesFinishesID: TcxGridDBColumn
          DataBinding.FieldName = 'FinishesID'
          Visible = False
          Width = 74
        end
        object tvJobFinishesLKWoodType: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'FinishesID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'FinishesID'
          Properties.ListColumns = <
            item
              FieldName = 'WoodType'
            end>
          Properties.ListSource = dsLKFinishes
          Width = 191
        end
        object tvJobFinishesLKFinishType: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'FinishesID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'FinishesID'
          Properties.ListColumns = <
            item
              FieldName = 'FinishType'
            end>
          Properties.ListSource = dsLKFinishes
          Width = 179
        end
        object tvJobFinishesLKFinishColor: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'FinishesID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'FinishesID'
          Properties.ListColumns = <
            item
              FieldName = 'FinishColor'
            end>
          Properties.ListSource = dsLKFinishes
          Width = 185
        end
      end
      object lvJobFinishes: TcxGridLevel
        GridView = tvJobFinishes
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 284
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 316
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 244
    Top = 6
  end
  object qryFinishes: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    Filtered = True
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM _vMfgFinishes'
    Parameters = <>
    Left = 152
    Top = 184
  end
  object dsFinishes: TDataSource
    DataSet = cdsFinishes
    Left = 152
    Top = 280
  end
  object qryWoodType: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM _MfgWoodType'
    Parameters = <>
    Left = 48
    Top = 200
  end
  object qryFinishType: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM _MfgFinishType'
    Parameters = <>
    Left = 48
    Top = 232
  end
  object qryFinishColor: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM _MfgFinishColor'
    Parameters = <>
    Left = 48
    Top = 264
  end
  object cdsFinishes: TClientDataSet
    Aggregates = <>
    Filtered = True
    Params = <>
    ProviderName = 'dspFinishes'
    Left = 152
    Top = 247
  end
  object dspFinishes: TDataSetProvider
    DataSet = qryFinishes
    Left = 152
    Top = 215
  end
  object alDB: TActionList
    Images = dmPartsQtyDataEntry.imgList
    OnUpdate = alDBUpdate
    Left = 352
    Top = 6
    object acPostParts: TAction
      Category = 'DBAction'
      Caption = 'Post Parts'
      Hint = 'Post Part Qtys'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acPostPartsExecute
    end
    object acCancelParts: TAction
      Category = 'DBAction'
      Caption = '&CancelParts'
      Hint = 'Cancel Parts Qtys'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelPartsExecute
    end
  end
  object cmdInsertFinishColor: TADOCommand
    Connection = dmPartsQtyDataEntry.conMPCS
    Parameters = <>
    Left = 232
    Top = 184
  end
  object qryFinishColorID: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT MIN(FinishColorID) FROM _MfgFinishColor WHERE Description' +
      ' = :Description'
    Parameters = <
      item
        Name = 'Description'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 150
        Value = Null
      end>
    Left = 264
    Top = 184
  end
  object datJobFinishes: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    Filtered = True
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JF.JobID'#13#10#9',JF.FinishesID'#13#10#9',F.WoodTypeID'#13#10#9',F.Finish' +
      'TypeID'#13#10#9',F.FinishColorID'#13#10#9',F.WoodType'#13#10#9',F.FinishType'#13#10#9',F.Fin' +
      'ishColor'#13#10'FROM _MfgJobFinishes JF'#13#10#9'INNER JOIN _vMfgFinishes F O' +
      'N F.FinishesID = JF.FinishesID'#13#10'WHERE JF.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 388471
      end>
    Left = 192
    Top = 184
  end
  object dspJobFinishes: TDataSetProvider
    DataSet = datJobFinishes
    Left = 192
    Top = 215
  end
  object cdsJobFinishes: TClientDataSet
    Aggregates = <>
    Filtered = True
    Params = <>
    ProviderName = 'dspJobFinishes'
    OnNewRecord = cdsJobFinishesNewRecord
    Left = 192
    Top = 247
    object cdsJobFinishesJobID: TIntegerField
      FieldName = 'JobID'
    end
    object cdsJobFinishesFinishesID: TIntegerField
      FieldName = 'FinishesID'
    end
    object cdsJobFinishesWoodTypeID: TIntegerField
      FieldName = 'WoodTypeID'
    end
    object cdsJobFinishesFinishTypeID: TIntegerField
      FieldName = 'FinishTypeID'
    end
    object cdsJobFinishesFinishColorID: TIntegerField
      FieldName = 'FinishColorID'
    end
    object cdsJobFinishesWoodType: TWideStringField
      FieldName = 'WoodType'
      Size = 150
    end
    object cdsJobFinishesFinishType: TWideStringField
      FieldName = 'FinishType'
      Size = 150
    end
    object cdsJobFinishesFinishColor: TWideStringField
      FieldName = 'FinishColor'
      Size = 150
    end
  end
  object dsJobFinishes: TDataSource
    DataSet = cdsJobFinishes
    Left = 192
    Top = 280
  end
  object dsWoodType: TDataSource
    DataSet = qryWoodType
    Left = 80
    Top = 200
  end
  object dsFinishType: TDataSource
    DataSet = qryFinishType
    Left = 80
    Top = 232
  end
  object dsFinishColor: TDataSource
    DataSet = qryFinishColor
    Left = 80
    Top = 264
  end
  object qryLKFinishes: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM _vMfgFinishes'
    Parameters = <>
    Left = 48
    Top = 296
  end
  object dsLKFinishes: TDataSource
    DataSet = qryLKFinishes
    Left = 80
    Top = 296
  end
  object qryJDFinish: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT Finish_Type, Wood_Type_Final'#13#10'FROM PcJobData WHERE ID = :' +
      'JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 360
    Top = 208
  end
  object dsJDFinish: TDataSource
    DataSet = qryJDFinish
    Left = 360
    Top = 240
  end
end
