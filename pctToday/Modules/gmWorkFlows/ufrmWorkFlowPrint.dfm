object frmWorkFlowPrint: TfrmWorkFlowPrint
  Left = 0
  Top = 0
  Caption = 'WorkFlow Print'
  ClientHeight = 623
  ClientWidth = 938
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 938
    Height = 623
    Align = alClient
    TabOrder = 0
    DesignSize = (
      938
      623)
    object grdWorkFlows: TcxGrid
      Left = 48
      Top = 9
      Width = 842
      Height = 600
      Anchors = [akLeft, akTop, akRight, akBottom]
      TabOrder = 0
      object tvWorkFlows: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsWorkFlows
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmWorkFlows.styOddRow
        Styles.Group = dmWorkFlows.styHeader
        object tvWorkFlowsWorkFlowName: TcxGridDBColumn
          DataBinding.FieldName = 'WorkFlowName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          OnGetDisplayText = tvWorkFlowsWorkFlowNameGetDisplayText
          HeaderAlignmentHorz = taCenter
          SortIndex = 2
          SortOrder = soAscending
          Width = 206
          IsCaptionAssigned = True
        end
        object tvWorkFlowsWorkFlowStepName: TcxGridDBColumn
          DataBinding.FieldName = 'WorkFlowStepName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          OnGetDisplayText = tvWorkFlowsWorkFlowNameGetDisplayText
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 150
          IsCaptionAssigned = True
        end
        object tvWorkFlowsSOPName: TcxGridDBColumn
          DataBinding.FieldName = 'SOPName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          OnGetDisplayText = tvWorkFlowsWorkFlowNameGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 651
          IsCaptionAssigned = True
        end
        object tvWorkFlowsWorkFlowStepID: TcxGridDBColumn
          DataBinding.FieldName = 'WorkFlowStepID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 84
        end
      end
      object lvWorkFlows: TcxGridLevel
        GridView = tvWorkFlows
      end
    end
  end
  object qryWorkFlows: TFDQuery
    Connection = dmWorkFlows.conWorkFlows
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      
        #9' FORMAT(ISNULL(WorkFlowStepID,0), '#39'##'#39')+'#39':'#39'+WorkFlowName AS Wor' +
        'kFlowName'
      
        #9',FORMAT(ISNULL(StepSortOrder,0), '#39'##'#39')+'#39':'#39'+ WorkFlowStepName AS' +
        ' WorkFlowStepName'
      #9',FORMAT(ISNULL(SOPSortOrder,0), '#39'##'#39')+'#39':'#39'+ SOPName AS SOPName'
      'FROM vAll'
      'WHERE WorkFlowID = :WorkFlowID '
      'ORDER BY StepSortOrder, SOPSortOrder')
    Left = 496
    Top = 416
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 17
      end>
  end
  object dsWorkFlows: TDataSource
    DataSet = qryWorkFlows
    Left = 568
    Top = 416
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 160
    Top = 336
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdWorkFlows
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 292
      PrinterPage.Header = 292
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Workflow')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -16
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45701.596283171300000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
