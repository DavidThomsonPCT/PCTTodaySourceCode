object frmWOClasses: TfrmWOClasses
  Left = 0
  Top = 0
  Caption = 'Work Order Classes'
  ClientHeight = 572
  ClientWidth = 398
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
    Width = 398
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmWorkorder.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object pnlLookups: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 398
    Height = 531
    Align = alClient
    Buttons = []
    Caption = 'Work Order Classes'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdLookups: TcxGrid
      Left = 1
      Top = 24
      Width = 390
      Height = 500
      Align = alClient
      TabOrder = 0
      object tvLookups: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsWOClasses
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvLookupsDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Work Order Class'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmWorkorder.styOdd
        object tvLookupsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLookupsDescription: TcxGridDBColumn
          Caption = 'Work Order Class'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 139
        end
        object tvLookupsWorkOrderCategoryID: TcxGridDBColumn
          Caption = 'Work Order Category'
          DataBinding.FieldName = 'WorkOrderCategoryID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWOCategories
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvLookupsActive: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'Active'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Active'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'Inactive'
              Value = False
            end
            item
            end>
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvLookups: TcxGridLevel
        Caption = 'Type'
        GridView = tvLookups
      end
    end
  end
  object alDB: TActionList
    Images = dmWorkorder.imgList
    OnUpdate = alDBUpdate
    Left = 64
    Top = 128
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 15
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 14
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsWOClasses: TDataSource
    DataSet = datWOClasses
    Left = 144
    Top = 177
  end
  object datWOClasses: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM WorkOrderClasses'
    Parameters = <>
    Left = 144
    Top = 145
  end
  object qryWOCategories: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM WorkOrderCategories'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 216
    Top = 145
  end
  object dsWOCategories: TDataSource
    DataSet = qryWOCategories
    Left = 216
    Top = 177
  end
end
