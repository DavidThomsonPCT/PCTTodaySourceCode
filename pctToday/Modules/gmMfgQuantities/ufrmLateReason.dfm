object frmLateReason: TfrmLateReason
  Left = 518
  Top = 205
  Caption = 'Late Reason'
  ClientHeight = 679
  ClientWidth = 1565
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
  object PCTResetGrid2: TPCTResetGrid
    Left = 192
    Top = 16
    Hint = 'Reset Grid to Default View'
    Caption = 'PCTResetGrid2'
    ParentShowHint = False
    ShowHint = True
  end
  object pnlGrid: TPanel
    Left = 0
    Top = 41
    Width = 1565
    Height = 638
    Align = alClient
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 1382
    object grdLateReason: TcxGrid
      Left = 1
      Top = 1
      Width = 1563
      Height = 636
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 1380
      object tvLateReason: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvLateReasonEditing
        DataController.DataSource = dsLateReason
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvLateReasonJobNum
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvLateReasonJobNum
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.Content = dmMfgQuantities.cxStyle21
        Styles.ContentOdd = dmMfgQuantities.styOdder
        Styles.Header = dmPartsQtyDataEntry.styBold
        OnCustomDrawColumnHeader = tvLateReasonCustomDrawColumnHeader
        object tvLateReasonManufID: TcxGridDBColumn
          DataBinding.FieldName = 'ManufID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvLateReasonJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvLateReasonTask_ID: TcxGridDBColumn
          Caption = 'LaborID'
          DataBinding.FieldName = 'Task_ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 59
        end
        object tvLateReasonJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvLateReasonPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvLateReasonMfg_Start: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'Mfg_Start'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.SaveTime = False
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvLateReasonOrders: TcxGridDBColumn
          DataBinding.FieldName = 'Orders'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvLateReasonTotalQty: TcxGridDBColumn
          Caption = 'Total Qty'
          DataBinding.FieldName = 'TotalQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0;-,0'
          HeaderAlignmentHorz = taCenter
          Width = 51
        end
        object tvLateReasonPercentComplete: TcxGridDBColumn
          Caption = '% Complete'
          DataBinding.FieldName = 'PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0%;-,0%'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvLateReasonRemainingQty: TcxGridDBColumn
          Caption = 'Remaining Qty'
          DataBinding.FieldName = 'RemainingQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 74
        end
        object tvLateReasonTask_Type: TcxGridDBColumn
          Caption = 'Task Type'
          DataBinding.FieldName = 'Task_Type'
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvLateReasonConstruction_Type: TcxGridDBColumn
          Caption = 'Construction Type'
          DataBinding.FieldName = 'Construction_Type'
          HeaderAlignmentHorz = taCenter
          Width = 112
        end
        object tvLateReasonBaseline: TcxGridDBColumn
          Caption = 'Remaining Task Hours'
          DataBinding.FieldName = 'Baseline'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvLateReasonGroup_Comments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'Group_Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvLateReasonSort_Dept: TcxGridDBColumn
          Caption = 'Sort Dept'
          DataBinding.FieldName = 'Sort_Dept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvLateReasonDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 106
        end
        object tvLateReasonTaskTime: TcxGridDBColumn
          Caption = 'Task Time'
          DataBinding.FieldName = 'TaskTime'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvLateReasonActualBaseline: TcxGridDBColumn
          Caption = 'Actual Baseline'
          DataBinding.FieldName = 'ActualBaseline'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object tvLateReasonJobComments: TcxGridDBColumn
          Caption = 'Job Comments'
          DataBinding.FieldName = 'JobComments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvLateReasonLateReason: TcxGridDBColumn
          Caption = 'Late Reason'
          DataBinding.FieldName = 'LateReason'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Bad Material'
            'Employee Error'
            'Late in Department'
            'Machinery Problems'
            'Quality Problem'
            'Staffing'
            'Waiting on Material'
            'Other')
          Properties.OnValidate = tvLateReasonLateReasonPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 166
        end
        object tvLateReasonPreviousLateReason: TcxGridDBColumn
          Caption = 'Previous Late Reason'
          DataBinding.FieldName = 'PreviousLateReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 166
        end
      end
      object lvLateReason: TcxGridLevel
        Caption = 'Parts'
        GridView = tvLateReason
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1565
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 1382
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 141
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMfgQuantities.imgList
      TabOrder = 0
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnResetGrid: TPCTResetGrid
        Left = 8
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLateReason
      end
      object ToolButton1: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 55
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLateReason
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 94
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLateReason
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
    end
  end
  object datLateReason: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9' MTQ.ManufID'#13#10#9',MTQ.JobID'#13#10#9',MTQ.Task_ID'#13#10#9',MTQ.TotalQ' +
      'ty'#13#10#9',MTQ.RemainingQty'#13#10#9',(MTQ.PercentComplete * 100) AS Percent' +
      'Complete'#13#10#9',MTQ.Group_Comments'#13#10#9',MRL.Sort_Dept'#13#10#9',MRL.Departmen' +
      't'#13#10#9',MRL.Task_Type'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Mfg_Start'#13#10#9',JD' +
      '.Construction_Type'#13#10#9',JD.Orders'#13#10#9',MTQ.RemainingQty / MRL.Task_T' +
      'ime_UnitsPerHour AS TaskTime'#13#10#9',MTQ.RemainingQty / MRL.Baseline_' +
      'UnitsPerHour AS Baseline'#13#10#9',MTQ.RemainingQty / MRL.Baseline_Unit' +
      'sPerHour / TD.ProductivityPercent AS ActualBaseline'#13#10#9',PQ.Commen' +
      'ts AS JobComments'#13#10#9',LR.LateReason '#13#10#9',COALESCE(LR.LateReason,(S' +
      'ELECT TOP 1 LateReason FROM Manuf_Late_Tasks WHERE ManufID = MTQ' +
      '.ManufID ORDER BY LateDays DESC)) AS PreviousLateReason '#13#10'FROM M' +
      'anuf_Task_Quantities MTQ'#13#10#9'INNER JOIN Manuf_Reference_Labor MRL ' +
      'ON MRL.LaborID = MTQ.Task_ID'#13#10#9'INNER JOIN PCJobData JD ON JD.ID ' +
      '= MTQ.JobID'#13#10#9'LEFT OUTER JOIN dbo.Manuf_Task_Department AS TD ON' +
      ' TD.TaskDepartmentID = MRL.TaskDepartmentID'#13#10#9'LEFT OUTER JOIN db' +
      'o._MfgPartsQty AS PQ ON PQ.JobID = MTQ.JobID AND PQ.PartsQtyID =' +
      ' MTQ.PartsQtyID'#13#10#9'LEFT OUTER JOIN _MfgLateReason LR ON LR.ManufI' +
      'D = MTQ.ManufID'#13#10'WHERE Schedule = '#39'(00) Today'#39' AND RemainingQty ' +
      '<> 0'#13#10'ORDER BY MTQ.PercentComplete DESC'
    Parameters = <>
    Left = 336
    Top = 144
  end
  object dsLateReason: TDataSource
    DataSet = cdsLateReason
    Left = 336
    Top = 256
  end
  object dspLateReason: TDataSetProvider
    DataSet = datLateReason
    Left = 336
    Top = 176
  end
  object cdsLateReason: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspLateReason'
    Left = 336
    Top = 216
  end
  object alDB: TActionList
    Images = dmMfgQuantities.imgList
    OnUpdate = alDBUpdate
    Left = 216
    Top = 200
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
  end
  object qryLateReason: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 LateReason'#13#10'FROM Manuf_Late_Tasks'#13#10'WHERE ManufID = ' +
      ':ManufID'#13#10'ORDER BY LateDays DESC'
    Parameters = <
      item
        Name = 'ManufID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 88
    Top = 273
  end
end
