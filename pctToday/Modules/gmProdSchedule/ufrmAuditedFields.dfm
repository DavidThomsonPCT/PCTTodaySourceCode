object frmAuditedFields: TfrmAuditedFields
  Left = 0
  Top = 0
  Caption = 'Action Fields'
  ClientHeight = 521
  ClientWidth = 1092
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1092
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProjectTimeline.ButtonImageList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 8
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 47
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 94
        Top = 0
        Hint = 'Export To Excel'
        Caption = 'Excel'
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
      end
    end
  end
  object grdAudit: TcxGrid
    Left = 0
    Top = 41
    Width = 1092
    Height = 480
    Align = alClient
    TabOrder = 1
    object tvAudit: TcxGridDBTableView
      OnEditing = tvAuditEditing
      DataController.DataSource = dsAuditedFields
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvAuditAuditTab
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvAuditAuditTab
        end>
      OptionsSelection.HideSelection = True
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvAuditCustomDrawColumnHeader
      object tvAuditID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAuditAuditTab: TcxGridDBColumn
        Caption = 'Action Tab'
        DataBinding.FieldName = 'AuditTab'
        PropertiesClassName = 'TcxTextEditProperties'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvAuditResponsibility: TcxGridDBColumn
        DataBinding.FieldName = 'Responsibility'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAuditAuditedField: TcxGridDBColumn
        Caption = 'Action Field'
        DataBinding.FieldName = 'AuditedField'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAuditOccurance: TcxGridDBColumn
        Caption = 'When Action Occurs'
        DataBinding.FieldName = 'Occurance'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 170
      end
      object tvAuditAuditEnds: TcxGridDBColumn
        Caption = 'When Action Ends'
        DataBinding.FieldName = 'AuditEnds'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 170
      end
      object tvAuditAuditType: TcxGridDBColumn
        Caption = 'What the Field is the Action For'
        DataBinding.FieldName = 'AuditType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 223
      end
      object tvAuditAuditStartDate: TcxGridDBColumn
        Caption = 'Action Start Date'
        DataBinding.FieldName = 'AuditStartDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 92
      end
    end
    object lvAudit: TcxGridLevel
      GridView = tvAudit
    end
  end
  object dsAuditedFields: TDataSource
    DataSet = datAuditedFields
    Left = 160
    Top = 272
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 256
    Top = 96
    PixelsPerInch = 96
    object styFinalize: TcxStyle
      AssignedValues = [svColor]
      Color = 11851260
    end
    object styLotStatus: TcxStyle
      AssignedValues = [svColor]
      Color = 12379351
    end
    object stySelectionsProcess: TcxStyle
      AssignedValues = [svColor]
      Color = 14994616
    end
    object styDelivery: TcxStyle
      AssignedValues = [svColor]
      Color = 13434879
    end
  end
  object datAuditedFields: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * '#13#10'FROM ProductionAuditedFields'
    Parameters = <>
    Left = 160
    Top = 216
  end
end
