object frmTaskList: TfrmTaskList
  Left = 0
  Top = 0
  Caption = 'Parts and Tasks Bridge'
  ClientHeight = 487
  ClientWidth = 1593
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
    Width = 1593
    Height = 487
    Align = alClient
    TabOrder = 0
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 1508
    object tvBridge: TcxGridDBTableView
      OnEditing = tvBridgeEditing
      DataController.DataSource = dsTaskList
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
      Styles.ContentOdd = dmMixedConstruction.styOdd
      Styles.Header = dmMixedConstruction.styBold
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
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvBridgeMultiplier: TcxGridDBColumn
        DataBinding.FieldName = 'Multiplier'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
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
        Caption = 'Parts Tasks Active'
        DataBinding.FieldName = 'PartsTasksActive'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBridgePartActive: TcxGridDBColumn
        Caption = 'Part Active'
        DataBinding.FieldName = 'PartActive'
        Visible = False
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
      object tvBridgeBaselineUnitsPerHour: TcxGridDBColumn
        Caption = 'Baseline Units / Hour'
        DataBinding.FieldName = 'Baseline_UnitsPerHour'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvBridge: TcxGridLevel
      GridView = tvBridge
    end
  end
  object dsTaskList: TDataSource
    DataSet = qryTaskList
    Left = 144
    Top = 152
  end
  object qryTaskList: TFDQuery
    Connection = dmMixedConstruction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM _vMfgPartsTasks '
      'WHERE PartID = :PartID')
    Left = 144
    Top = 104
    ParamData = <
      item
        Name = 'PARTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
