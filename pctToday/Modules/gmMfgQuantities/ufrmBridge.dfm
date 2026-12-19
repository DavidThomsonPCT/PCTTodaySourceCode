object frmBridge: TfrmBridge
  Left = 0
  Top = 0
  Caption = 'Parts and Tasks Bridge'
  ClientHeight = 487
  ClientWidth = 1508
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdBridge: TcxGrid
    Left = 0
    Top = 0
    Width = 1508
    Height = 487
    Align = alClient
    TabOrder = 0
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvBridge: TcxGridDBTableView
      DataController.DataSource = dsBridge
      DataController.Summary.FooterSummaryItems = <
        item
          Format = 'Tasks: ,0'
          Kind = skCount
          Column = tvBridgeLaborID
        end>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.ColumnAutoWidth = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
      Styles.Header = dmPartsQtyDataEntry.styBold
      object tvBridgePartsTasksID: TcxGridDBColumn
        Caption = 'PartsTasks ID'
        DataBinding.FieldName = 'PartsTasksID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvBridgePartID: TcxGridDBColumn
        Caption = 'Part ID'
        DataBinding.FieldName = 'PartID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvBridgeConstructionTypeID: TcxGridDBColumn
        Caption = 'Const. Type ID'
        DataBinding.FieldName = 'ConstructionTypeID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvBridgeConstructionType: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'ConstructionType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBridgePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvBridgeLaborID: TcxGridDBColumn
        Caption = 'Labor ID'
        DataBinding.FieldName = 'LaborID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvBridgeMultiplier: TcxGridDBColumn
        DataBinding.FieldName = 'Multiplier'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvBridgeSort_Dept: TcxGridDBColumn
        Caption = 'Sort Department'
        DataBinding.FieldName = 'Sort_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvBridgeDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvBridgeWorkCell: TcxGridDBColumn
        DataBinding.FieldName = 'WorkCell'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvBridgeWorkstation: TcxGridDBColumn
        DataBinding.FieldName = 'Workstation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvBridgeTask_Type: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'Task_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvBridgePartsTasksActive: TcxGridDBColumn
        Caption = 'PartsTasks Active'
        DataBinding.FieldName = 'PartsTasksActive'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBridgePartActive: TcxGridDBColumn
        Caption = 'Part Active'
        DataBinding.FieldName = 'PartActive'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBridgeTaskActive: TcxGridDBColumn
        Caption = 'Task Active'
        DataBinding.FieldName = 'TaskActive'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBridgeCritical: TcxGridDBColumn
        DataBinding.FieldName = 'Critical'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvBridge: TcxGridLevel
      GridView = tvBridge
    end
  end
  object qryBridge: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM _vMfgPartsTasks WHERE PartID = :PartID'
    Parameters = <
      item
        Name = 'PartID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 4
      end>
    Left = 144
    Top = 120
  end
  object dsBridge: TDataSource
    DataSet = qryBridge
    Left = 144
    Top = 152
  end
end
