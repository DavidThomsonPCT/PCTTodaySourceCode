object frmJobTasks: TfrmJobTasks
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Tasks to be Created'
  ClientHeight = 718
  ClientWidth = 828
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
  object pnlButtons: TPanel
    Left = 0
    Top = 677
    Width = 828
    Height = 41
    Align = alBottom
    ParentBackground = False
    TabOrder = 1
    DesignSize = (
      828
      41)
    object btnYes: TButton
      Left = 19
      Top = 8
      Width = 110
      Height = 25
      Caption = 'OK, Create Tasks'
      ModalResult = 6
      TabOrder = 0
    end
    object btnNO: TButton
      Left = 696
      Top = 8
      Width = 110
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Don'#39't Create Tasks'
      ModalResult = 7
      TabOrder = 1
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 0
    Width = 828
    Height = 677
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    object grdTasks: TcxGrid
      Left = 1
      Top = 1
      Width = 826
      Height = 675
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvTasks: TcxGridDBTableView
        DataController.DataSource = dsGridLayout
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = 'Tasks: ,0'
            Kind = skCount
            Column = tvTasksTask_Type
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvTasksTotalQty
          end
          item
            Format = 'Parts: ,0'
            Kind = skSum
            OnGetText = tvTasksTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems2GetText
            Column = tvTasksPartID
          end>
        DataController.Summary.OnAfterSummary = tvTasksDataControllerSummaryAfterSummary
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsSelection.InvertSelect = False
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
        Styles.Header = dmPartsQtyDataEntry.styBold
        object tvTasksPartsQtyID: TcxGridDBColumn
          Caption = 'PartsQty ID'
          DataBinding.FieldName = 'PartsQtyID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 128
        end
        object tvTasksManufID: TcxGridDBColumn
          Caption = 'Manuf ID'
          DataBinding.FieldName = 'ManufID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvTasksJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 74
        end
        object tvTasksPartID: TcxGridDBColumn
          Caption = 'Part'
          DataBinding.FieldName = 'PartID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'PartID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsParts
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvTasksTask_ID: TcxGridDBColumn
          Caption = 'Task ID'
          DataBinding.FieldName = 'Task_ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 74
        end
        object tvTasksTask_Type: TcxGridDBColumn
          Caption = 'Task '
          DataBinding.FieldName = 'Task_ID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'LaborID'
          Properties.ListColumns = <
            item
              FieldName = 'Task_Type'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTasks
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvTasksTotalQty: TcxGridDBColumn
          Caption = 'Total Qty'
          DataBinding.FieldName = 'TotalQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 116
        end
        object tvTasksPaint: TcxGridDBColumn
          Caption = 'Paint'
          DataBinding.FieldName = 'PartsQtyID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'PartsQtyID'
          Properties.ListColumns = <
            item
              FieldName = 'FinishColor'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsPaints
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
      end
      object lvTasks: TcxGridLevel
        GridView = tvTasks
      end
    end
  end
  object qryGridLayout: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT [ManufID]'#13#10'      ,[JobID]'#13#10'      ,[Task_ID]'#13#10'      ,[Tota' +
      'lQty]'#13#10'      ,[Group_Comments]'#13#10'      ,[PartID]'#13#10'      ,[PartsQt' +
      'yID]'#13#10'FROM [Manuf_Task_Quantities] '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '391264'
      end>
    Left = 32
    Top = 64
  end
  object dsGridLayout: TDataSource
    DataSet = qryGridLayout
    Left = 64
    Top = 64
  end
  object qryParts: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM _MfgPart'
    Parameters = <>
    Left = 24
    Top = 136
  end
  object dsParts: TDataSource
    DataSet = qryParts
    Left = 56
    Top = 136
  end
  object qryTasks: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM _vMfgTasks'
    Parameters = <>
    Left = 24
    Top = 192
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 56
    Top = 192
  end
  object qryPaints: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT PQ.PartsQtyID'#13#10#9',F.FinishColor'#13#10'FROM _MfgPartsQty PQ'#13#10#9'IN' +
      'NER JOIN _vMfgFinishes F ON F.FinishesID = PQ.FinishesID'#13#10#9'INNER' +
      ' JOIN _MfgPart P ON P.PartID = PQ.PartID AND P.IsPaintCan = 1'
    Parameters = <>
    Left = 56
    Top = 304
  end
  object dsPaints: TDataSource
    DataSet = qryPaints
    Left = 96
    Top = 304
  end
end
