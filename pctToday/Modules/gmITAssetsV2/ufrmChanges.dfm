object frmChanges: TfrmChanges
  Left = 0
  Top = 0
  Caption = 'Change Audit'
  ClientHeight = 615
  ClientWidth = 948
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object grdAudit: TcxGrid
    Left = 0
    Top = 0
    Width = 948
    Height = 615
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 977
    ExplicitHeight = 273
    object tvAudit: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvAuditEditing
      DataController.DataSource = dsAudit
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmAssets.styOdd
      Styles.Header = dmAssets.styBold
      object tvAuditType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvAuditTableName: TcxGridDBColumn
        Caption = 'Table Name'
        DataBinding.FieldName = 'TableName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAuditPK: TcxGridDBColumn
        DataBinding.FieldName = 'PK'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object tvAuditFieldName: TcxGridDBColumn
        Caption = 'Field Changed'
        DataBinding.FieldName = 'FieldName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvAuditOldValue: TcxGridDBColumn
        Caption = 'Old Value'
        DataBinding.FieldName = 'OldValue'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvAuditNewValue: TcxGridDBColumn
        Caption = 'New Value'
        DataBinding.FieldName = 'NewValue'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvAuditUserName: TcxGridDBColumn
        Caption = 'User Name'
        DataBinding.FieldName = 'UserName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAuditUpdateDate: TcxGridDBColumn
        Caption = 'Update Date'
        DataBinding.FieldName = 'UpdateDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 132
      end
    end
    object lvAudit: TcxGridLevel
      GridView = tvAudit
    end
  end
  object qryAudit: TFDQuery
    Connection = dmAssets.conAssets
    SQL.Strings = (
      'SELECT '
      #9'Type'
      #9',TableName'
      #9',PK'
      #9',FieldName'
      #9',OldValue'
      #9',NewValue'
      #9',UpdateDate'
      #9',UserName'
      'FROM Audit'
      'WHERE TableName = :Tablename'
      #9'AND dbo.fnNumericOnly(PK) = :ID')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'TABLENAME'
        DataType = ftString
        ParamType = ptInput
        Value = 'Computers'
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 128
      end>
  end
  object dsAudit: TDataSource
    DataSet = qryAudit
    Left = 224
    Top = 160
  end
end
