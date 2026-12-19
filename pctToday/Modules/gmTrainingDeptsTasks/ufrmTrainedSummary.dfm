object frmTrainedSummary: TfrmTrainedSummary
  Left = 0
  Top = 0
  Caption = 'Trained Summary'
  ClientHeight = 568
  ClientWidth = 927
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 927
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 923
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 305
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmTrainingDepstTasks.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTrained
      end
      object btnReset: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnReset'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTrained
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTrained
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTrained
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 9
        Style = tbsSeparator
      end
    end
  end
  object pnlTrained: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 927
    Height = 527
    Align = alClient
    Buttons = []
    Caption = 'Trained'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 923
    ExplicitHeight = 526
    object grdTrained: TcxGrid
      Left = 1
      Top = 24
      Width = 919
      Height = 496
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 915
      ExplicitHeight = 495
      object tvTrained: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsTrained
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvTrainedEmployee
          end
          item
            Format = ',0.00 hrs;(,0.00) hrs'
            Kind = skSum
            Position = spFooter
            Column = tvTrainedHours
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvTrainedEmployee
          end
          item
            Format = ',0.00 hrs;(,0.00) hrs'
            Kind = skSum
            Column = tvTrainedHours
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTrainingDepstTasks.styOddRow
        object tvTrainedTaskID: TcxGridDBColumn
          Caption = 'Task ID'
          DataBinding.FieldName = 'TaskID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTrainedDepartment: TcxGridDBColumn
          Caption = 'Trained Department'
          DataBinding.FieldName = 'Department'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTrainedTask: TcxGridDBColumn
          Caption = 'Trained Task'
          DataBinding.FieldName = 'Task'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTrainedEmployeeID: TcxGridDBColumn
          Caption = 'Emp. ID'
          DataBinding.FieldName = 'EmployeeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTrainedEmployee: TcxGridDBColumn
          DataBinding.FieldName = 'Employee'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTrainedColumn1: TcxGridDBColumn
          Caption = 'Emp. Department'
          DataBinding.FieldName = 'EmpDepartment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTrainedTrainerID: TcxGridDBColumn
          Caption = 'Trainer ID'
          DataBinding.FieldName = 'TrainerID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTrainedTrainer: TcxGridDBColumn
          DataBinding.FieldName = 'Trainer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTrainedTrainingDate: TcxGridDBColumn
          Caption = 'Training Date'
          DataBinding.FieldName = 'TrainingDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
        object tvTrainedHours: TcxGridDBColumn
          Caption = 'Trained Hours '
          DataBinding.FieldName = 'Hours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00 hrs;(,0.00) hrs'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvTrained: TcxGridLevel
        GridView = tvTrained
      end
    end
  end
  object qryTrained: TADODataSet
    Connection = dmTrainingDepstTasks.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      #13#10'SELECT '#13#10#9'TT.TaskID'#13#10#9',D.Department'#13#10#9',T.Task'#13#10#9',TT.EmployeeID' +
      ', E.FullName AS Employee, E.SubDept AS EmpDepartment'#13#10#9',TT.Train' +
      'erID, TR.FullName AS Trainer'#13#10#9',TT.TrainingDate'#13#10#9',TT.Hours'#13#10'FRO' +
      'M Training_Time TT '#13#10#9'INNER JOIN Training_Time_Tasks T ON T.ID =' +
      ' TT.TaskID '#13#10#9'INNER JOIN Training_Time_Departments D ON D.ID = T' +
      '.DepartmentID'#13#10#9'INNER JOIN Training_Employees E ON E.ID = TT.Emp' +
      'loyeeID'#13#10#9'INNER JOIN Training_Employees TR ON TR.ID = TT.Trainer' +
      'ID'
    Parameters = <>
    Left = 448
    Top = 241
  end
  object dsTrained: TDataSource
    DataSet = qryTrained
    Left = 448
    Top = 297
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 214
    Top = 272
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdTrained
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45084.294606157400000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
