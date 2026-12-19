inherited frmParts: TfrmParts
  Left = 2104
  Top = 53
  Caption = 'Parts'
  ClientHeight = 802
  ClientWidth = 1680
  Position = poMainFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1698
  ExplicitHeight = 843
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 783
    Width = 1680
    ExplicitTop = 783
    ExplicitWidth = 1680
  end
  object pnlMain: TPanel [1]
    Left = 0
    Top = 41
    Width = 1680
    Height = 742
    Align = alClient
    TabOrder = 1
    object pcParts: TcxPageControl
      Left = 1
      Top = 1
      Width = 1678
      Height = 740
      Align = alClient
      TabOrder = 0
      Properties.CustomButtons.Buttons = <>
      ClientRectBottom = 736
      ClientRectLeft = 4
      ClientRectRight = 1674
      ClientRectTop = 4
    end
    object grdPart: TcxGrid
      Left = 1
      Top = 1
      Width = 1678
      Height = 740
      Align = alClient
      TabOrder = 1
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvPart: TcxGridDBTableView
        OnCellClick = tvPartCellClick
        DataController.DataSource = dsPart
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'PartID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvPartDescription
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPartDescription
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Part'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmParts.styOddRow
        Styles.OnGetContentStyle = tvPartStylesGetContentStyle
        Styles.Header = dmParts.styBold
        OnCustomDrawColumnHeader = tvPartCustomDrawColumnHeader
        object tvPartPartID: TcxGridDBColumn
          Caption = 'Part ID'
          DataBinding.FieldName = 'PartID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPartDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 264
        end
        object tvPartConstructionTypeID: TcxGridDBColumn
          Caption = 'Construction Type'
          DataBinding.FieldName = 'ConstructionTypeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ConstructionTypeID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsLKConstructionType
          HeaderAlignmentHorz = taCenter
          Width = 144
        end
        object tvPartPartTypeID: TcxGridDBColumn
          Caption = 'Part Type'
          DataBinding.FieldName = 'PartTypeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'PartTypeID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsLKPartType
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPartPartCategoryID: TcxGridDBColumn
          Caption = 'Part Category'
          DataBinding.FieldName = 'PartCategoryID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'PartCategoryID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsPartCategory
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPartFinishTypeID: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'FinishTypeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'FinishTypeID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFinishType
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPartDisplaySequence: TcxGridDBColumn
          Caption = 'Display Sequence'
          DataBinding.FieldName = 'DisplaySequence'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPartCalculated: TcxGridDBColumn
          DataBinding.FieldName = 'Calculated'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPartMaxValue: TcxGridDBColumn
          Caption = 'Max Value'
          DataBinding.FieldName = 'MaxValue'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPartIsPaintCan: TcxGridDBColumn
          Caption = 'Is Paint Can'
          DataBinding.FieldName = 'IsPaintCan'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPartActive: TcxGridDBColumn
          DataBinding.FieldName = 'Active'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPartComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPartAddedComments: TcxGridDBColumn
          Caption = 'Added Comments'
          DataBinding.FieldName = 'AddedComments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPartRemovedComments: TcxGridDBColumn
          Caption = 'Removed Comments'
          DataBinding.FieldName = 'RemovedComments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object lvPart: TcxGridLevel
        GridView = tvPart
      end
    end
  end
  object pnlTop: TPanel [2]
    Left = 0
    Top = 0
    Width = 1680
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 2
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 423
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmParts.ButtonImageList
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
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnConstructionType: TToolButton
        Left = 94
        Top = 0
        Hint = 'Construction Type Maintenance'
        Caption = 'Construction Type'
        ImageIndex = 13
        OnClick = btnConstructionTypeClick
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnPartType: TToolButton
        Left = 141
        Top = 0
        Hint = 'Part Type Maintenance'
        Caption = 'Part Type'
        ImageIndex = 13
        OnClick = btnPartTypeClick
      end
      object ToolButton1: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 21
        Style = tbsSeparator
      end
      object btnPartCategory: TToolButton
        Left = 188
        Top = 0
        Hint = 'Part Category Maintenance'
        Caption = 'Part Category'
        ImageIndex = 13
        OnClick = btnPartCategoryClick
      end
      object ToolButton6: TToolButton
        Left = 227
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 24
        Style = tbsSeparator
      end
      object btnViewLog: TToolButton
        Left = 235
        Top = 0
        Hint = 'Change Log for Parts'
        Caption = 'View Log'
        ImageIndex = 22
        OnClick = btnViewLogClick
      end
      object ToolButton5: TToolButton
        Left = 274
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 24
        Style = tbsSeparator
      end
      object tbBRidge: TToolButton
        Left = 282
        Top = 0
        Hint = 'Build some Bridges'
        Caption = 'Bridge'
        ImageIndex = 23
        OnClick = tbBRidgeClick
      end
      object ToolButton4: TToolButton
        Left = 321
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 24
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 329
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'Export to Excel'
        ImageIndex = 24
        OnClick = btnExportToExcelClick
      end
      object ToolButton8: TToolButton
        Left = 368
        Top = 0
        Width = 8
        Caption = 'ToolButton8'
        ImageIndex = 25
        Style = tbsSeparator
      end
      object btnCalcs: TToolButton
        Left = 376
        Top = 0
        Hint = 'Show Calculations for Part'
        Caption = 'Calcs'
        ImageIndex = 11
        OnClick = btnCalcsClick
      end
      object ToolButton7: TToolButton
        Left = 415
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 12
        Style = tbsSeparator
      end
    end
    object GroupBox1: TGroupBox
      Left = 424
      Top = 1
      Width = 166
      Height = 39
      Align = alLeft
      Caption = 'Search'
      TabOrder = 1
      object edtSearch: TEdit
        Left = 8
        Top = 13
        Width = 150
        Height = 21
        TabOrder = 0
        OnChange = edtSearchChange
      end
    end
    object cbEdit: TCheckBox
      Left = 596
      Top = 13
      Width = 109
      Height = 17
      Caption = 'Add/Edit Parts'
      TabOrder = 2
      OnClick = cbEditClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 176
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 214
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 140
  end
  object datPart: TADODataSet
    Connection = dmParts.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT'#13#10#9' P.PartID'#13#10#9',P.Description'#13#10#9',P.ConstructionTypeID'#13#10#9',P' +
      '.PartTypeID'#13#10#9',P.PartCategoryID'#13#10#9',P.FinishTypeID'#13#10#9',P.DisplaySe' +
      'quence'#13#10#9',PC.Calculated'#13#10#9',P.MaxValue'#13#10#9',P.IsPaintCan'#13#10#9',P.Activ' +
      'e'#13#10#9',P.Comments'#13#10#9',P.AddedComments'#13#10#9',P.RemovedComments'#13#10'FROM _M' +
      'fgPart P'#13#10#9'LEFT OUTER JOIN '#13#10#9'('#13#10#9'SELECT DISTINCT'#13#10#9#9' P.PartID'#13#10 +
      #9#9',CASE '#13#10#9#9#9'WHEN PCM.TotalPartID IS NULL AND PCD.PartID IS NULL' +
      ' THEN '#39'Stand Alone'#39#13#10#9#9#9'WHEN PCM.TotalPartID IS NOT NULL THEN '#39'I' +
      's Calc'#39#13#10#9#9#9'WHEN PCD.PartID IS NOT NULL THEN '#39'In Calc'#39#13#10#9#9' END A' +
      'S Calculated'#13#10#9'FROM _MfgPart P'#13#10#9#9'LEFT OUTER JOIN _MfgPartCalc P' +
      'CM ON PCM.TotalPartID = P.PartID'#13#10#9#9'LEFT OUTER JOIN _MfgPartCalc' +
      ' PCD ON PCD.PartID = P.PartID'#13#10#9') PC ON PC.PartID = P.PartID'
    Parameters = <>
    Left = 304
    Top = 168
    object datPartPartID: TAutoIncField
      FieldName = 'PartID'
      ReadOnly = True
    end
    object datPartDescription: TStringField
      FieldName = 'Description'
      ProviderFlags = [pfInUpdate]
      Size = 150
    end
    object datPartConstructionTypeID: TIntegerField
      FieldName = 'ConstructionTypeID'
      ProviderFlags = [pfInUpdate]
    end
    object datPartPartTypeID: TIntegerField
      FieldName = 'PartTypeID'
      ProviderFlags = [pfInUpdate]
    end
    object datPartPartCategoryID: TIntegerField
      FieldName = 'PartCategoryID'
      ProviderFlags = [pfInUpdate]
    end
    object datPartFinishTypeID: TIntegerField
      FieldName = 'FinishTypeID'
      ProviderFlags = [pfInUpdate]
    end
    object datPartDisplaySequence: TIntegerField
      FieldName = 'DisplaySequence'
      ProviderFlags = [pfInUpdate]
    end
    object datPartCalculated: TStringField
      FieldName = 'Calculated'
      ProviderFlags = [pfInUpdate]
      ReadOnly = True
      Size = 11
    end
    object datPartMaxValue: TIntegerField
      FieldName = 'MaxValue'
      ProviderFlags = [pfInUpdate]
    end
    object datPartIsPaintCan: TBooleanField
      FieldName = 'IsPaintCan'
      ProviderFlags = [pfInUpdate]
    end
    object datPartActive: TBooleanField
      FieldName = 'Active'
      ProviderFlags = [pfInUpdate]
    end
    object datPartComments: TMemoField
      FieldName = 'Comments'
      ProviderFlags = [pfInUpdate]
      BlobType = ftMemo
    end
    object datPartAddedComments: TMemoField
      FieldName = 'AddedComments'
      ProviderFlags = [pfInUpdate]
      BlobType = ftMemo
    end
    object datPartRemovedComments: TMemoField
      FieldName = 'RemovedComments'
      ProviderFlags = [pfInUpdate]
      BlobType = ftMemo
    end
  end
  object dspPart: TDataSetProvider
    DataSet = datPart
    Left = 416
    Top = 184
  end
  object cdsPart: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPart'
    ReadOnly = True
    BeforePost = cdsPartBeforePost
    Left = 448
    Top = 184
  end
  object dsPart: TDataSource
    DataSet = cdsPart
    Left = 480
    Top = 184
  end
  object qryConstructionType: TADODataSet
    Connection = dmParts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT [ConstructionTypeID] ,[Description] FROM [mpcs].[dbo].[_M' +
      'fgConstructionType]'
    Parameters = <>
    Left = 384
    Top = 232
  end
  object dsLKConstructionType: TDataSource
    DataSet = qryConstructionType
    Left = 416
    Top = 232
  end
  object qryPartType: TADODataSet
    Connection = dmParts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT [PartTypeID], [Description] FROM [mpcs].[dbo].[_MfgPartTy' +
      'pe]'
    Parameters = <>
    Left = 384
    Top = 264
  end
  object dsLKPartType: TDataSource
    DataSet = qryPartType
    Left = 416
    Top = 264
  end
  object alDB: TActionList
    Images = dmParts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 536
    Top = 184
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object pmChangeLog: TPopupMenu
    Left = 568
    Top = 184
    object ShowChangeLog1: TMenuItem
      Caption = 'Show Change Log'
      OnClick = ShowChangeLog1Click
    end
  end
  object qryFinishType: TADODataSet
    Connection = dmParts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT FinishTypeID, Description'#13#10'FROM _MfgFinishType'#13#10'ORDER BY ' +
      'Description'
    Parameters = <>
    Left = 384
    Top = 296
  end
  object dsFinishType: TDataSource
    DataSet = qryFinishType
    Left = 416
    Top = 296
  end
  object qryPartCategory: TADODataSet
    Connection = dmParts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT PartCategoryID, Description FROM _MfgPartCategory'
    Parameters = <>
    Left = 384
    Top = 328
  end
  object dsPartCategory: TDataSource
    DataSet = qryPartCategory
    Left = 416
    Top = 328
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 62
    Top = 245
  end
end
