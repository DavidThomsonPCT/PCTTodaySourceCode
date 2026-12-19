object frmOptionsPricingForm: TfrmOptionsPricingForm
  Left = 1201
  Top = 173
  Caption = 'Options Pricing Data Entry Form'
  ClientHeight = 817
  ClientWidth = 640
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 640
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmOptionsPricing.imgList
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 49
      Top = 0
      Action = acCancel
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object pnlItem: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 640
    Height = 427
    Align = alTop
    Buttons = []
    Caption = 'Item Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 1
    object gbDims: TGroupBox
      Left = 263
      Top = 187
      Width = 142
      Height = 197
      Caption = 'Dimensions'
      TabOrder = 1
      object Label1: TLabel
        Left = 14
        Top = 86
        Width = 28
        Height = 13
        Caption = 'Width'
      end
      object lblHeight: TLabel
        Left = 11
        Top = 49
        Width = 31
        Height = 13
        Caption = 'Height'
      end
      object lblDepth: TLabel
        Left = 13
        Top = 123
        Width = 29
        Height = 13
        Caption = 'Depth'
      end
      object edWidth: TcxDBTextEdit
        Left = 48
        Top = 83
        DataBinding.DataField = 'Width'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        Width = 80
      end
      object edHeight: TcxDBTextEdit
        Left = 48
        Top = 46
        DataBinding.DataField = 'Height'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        TabOrder = 0
        Width = 80
      end
      object edDepth: TcxDBTextEdit
        Left = 48
        Top = 120
        DataBinding.DataField = 'Depth'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Width = 80
      end
    end
    object gbItemInfo: TGroupBox
      Left = 1
      Top = 24
      Width = 624
      Height = 163
      Align = alTop
      TabOrder = 0
      object lblUOM: TLabel
        Left = 394
        Top = 88
        Width = 93
        Height = 13
        Caption = 'Unit of Measure (1)'
      end
      object lblStockItem: TLabel
        Left = 414
        Top = 37
        Width = 73
        Height = 13
        Caption = 'PCT Stock Item'
      end
      object lblDescription: TLabel
        Left = 41
        Top = 88
        Width = 53
        Height = 13
        Caption = 'Description'
      end
      object lblTerminology: TLabel
        Left = 36
        Top = 64
        Width = 58
        Height = 13
        Caption = 'Terminology'
      end
      object lblCategory: TLabel
        Left = 50
        Top = 37
        Width = 45
        Height = 13
        Caption = 'Category'
      end
      object lblListPrice: TLabel
        Left = 395
        Top = 64
        Width = 92
        Height = 13
        Caption = 'PCT Retail Price (1)'
      end
      object lblOPID: TLabel
        Left = 465
        Top = 10
        Width = 22
        Height = 13
        Caption = 'ID #'
      end
      object Label2: TLabel
        Left = 394
        Top = 137
        Width = 93
        Height = 13
        Caption = 'Unit of Measure (2)'
      end
      object Label3: TLabel
        Left = 395
        Top = 112
        Width = 92
        Height = 13
        Caption = 'PCT Retail Price (2)'
      end
      object Label13: TLabel
        Left = 68
        Top = 10
        Width = 24
        Height = 13
        Caption = 'Type'
      end
      object memDescription: TcxDBMemo
        Left = 100
        Top = 83
        DataBinding.DataField = 'Description'
        DataBinding.DataSource = dsOptions
        TabOrder = 3
        Height = 72
        Width = 229
      end
      object edUOM: TcxDBTextEdit
        Left = 493
        Top = 85
        DataBinding.DataField = 'UnitOfMeasure'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        TabOrder = 7
        Width = 119
      end
      object cbStockItem: TcxDBComboBox
        Left = 493
        Top = 34
        DataBinding.DataField = 'StockItem'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Yes'
          'No'
          'N/A')
        TabOrder = 5
        Width = 50
      end
      object edTerminology: TcxDBTextEdit
        Left = 100
        Top = 61
        DataBinding.DataField = 'Terminology'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Width = 229
      end
      object cbCategory: TcxDBLookupComboBox
        Left = 100
        Top = 34
        DataBinding.DataField = 'Category'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        Properties.GridMode = True
        Properties.KeyFieldNames = 'OP_Category'
        Properties.ListColumns = <
          item
            FieldName = 'OP_Category'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsCategory
        TabOrder = 1
        Width = 120
      end
      object edListPrice: TcxDBTextEdit
        Left = 493
        Top = 61
        DataBinding.DataField = 'ListPrice'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        TabOrder = 6
        Width = 119
      end
      object edOPID: TcxDBTextEdit
        Left = 493
        Top = 7
        TabStop = False
        DataBinding.DataField = 'OPID'
        DataBinding.DataSource = dsOptions
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 4
        Width = 47
      end
      object edtUnitOfMeasure2: TcxDBTextEdit
        Left = 493
        Top = 134
        DataBinding.DataField = 'UnitOfMeasure2'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        TabOrder = 9
        Width = 119
      end
      object edtListPrice2: TcxDBTextEdit
        Left = 493
        Top = 109
        DataBinding.DataField = 'ListPrice2'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        TabOrder = 8
        Width = 119
      end
      object cbType: TcxDBLookupComboBox
        Left = 100
        Top = 7
        DataBinding.DataField = 'Type'
        DataBinding.DataSource = dsOptions
        Properties.Alignment.Horz = taCenter
        Properties.GridMode = True
        Properties.KeyFieldNames = 'Type'
        Properties.ListColumns = <
          item
            FieldName = 'Type'
          end>
        Properties.ListOptions.AnsiSort = True
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsType
        TabOrder = 0
        Width = 120
      end
    end
    object edHyperlink: TcxDBHyperLinkEdit
      Left = 9
      Top = 390
      DataBinding.DataField = 'Hyperlink'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      Properties.SingleClick = True
      Properties.Prefix = ''
      TabOrder = 2
      Width = 604
    end
    object gbRequirements: TGroupBox
      Left = 412
      Top = 187
      Width = 213
      Height = 197
      Caption = 'Requirements'
      TabOrder = 3
      object memRequirements: TcxDBRichEdit
        Left = 5
        Top = 16
        DataBinding.DataField = 'Requirements'
        DataBinding.DataSource = dsOptions
        ParentShowHint = False
        PopupMenu = popRichEdits
        Properties.ReadOnly = False
        ShowHint = False
        TabOrder = 0
        Height = 173
        Width = 202
      end
    end
    object gbGrids: TGroupBox
      Left = 1
      Top = 192
      Width = 255
      Height = 192
      TabOrder = 4
      object cxGrid1: TcxGrid
        Left = 8
        Top = 5
        Width = 108
        Height = 179
        TabOrder = 0
        OnEnter = cxGrid1Enter
        object gvWoodMain: TcxGridDBTableView
          OnKeyDown = gvWoodMainKeyDown
          Navigator.Buttons.CustomButtons = <>
          Navigator.Buttons.First.Visible = True
          Navigator.Buttons.PriorPage.Visible = True
          Navigator.Buttons.Prior.Visible = True
          Navigator.Buttons.Next.Visible = True
          Navigator.Buttons.NextPage.Visible = True
          Navigator.Buttons.Last.Visible = True
          Navigator.Buttons.Insert.Visible = True
          Navigator.Buttons.Append.Visible = False
          Navigator.Buttons.Delete.Visible = True
          Navigator.Buttons.Edit.Visible = True
          Navigator.Buttons.Post.Visible = True
          Navigator.Buttons.Cancel.Visible = True
          Navigator.Buttons.Refresh.Visible = True
          Navigator.Buttons.SaveBookmark.Visible = True
          Navigator.Buttons.GotoBookmark.Visible = True
          Navigator.Buttons.Filter.Visible = True
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCanFocusRecord = gvWoodMainCanFocusRecord
          OnEditing = gvWoodMainEditing
          OnEditKeyDown = gvWoodMainEditKeyDown
          DataController.DataSource = dsWoodMain
          DataController.KeyFieldNames = 'ID'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          Filtering.ColumnFilteredItemsList = True
          NewItemRow.InfoText = 'Add new type'
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.IncSearch = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsData.Appending = True
          OptionsData.Inserting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          OnColumnHeaderClick = gvWoodMainColumnHeaderClick
          object gvWoodMainID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            Visible = False
          end
          object gvWoodMainOptionsID: TcxGridDBColumn
            DataBinding.FieldName = 'OptionsID'
            DataBinding.IsNullValueType = True
            Visible = False
          end
          object gvWoodMainWood: TcxGridDBColumn
            Caption = 'Wood Type:'
            DataBinding.FieldName = 'Wood'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsEditList
            Properties.KeyFieldNames = 'Wood'
            Properties.ListColumns = <
              item
                FieldName = 'Wood'
              end>
            Properties.ListSource = dsWood
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = gvWoodMain
        end
      end
      object cxGrid2: TcxGrid
        Left = 138
        Top = 5
        Width = 108
        Height = 179
        TabOrder = 1
        OnEnter = cxGrid2Enter
        object gvFinishMain: TcxGridDBTableView
          OnKeyDown = gvFinishMainKeyDown
          Navigator.Buttons.CustomButtons = <>
          Navigator.Buttons.First.Visible = True
          Navigator.Buttons.PriorPage.Visible = True
          Navigator.Buttons.Prior.Visible = True
          Navigator.Buttons.Next.Visible = True
          Navigator.Buttons.NextPage.Visible = True
          Navigator.Buttons.Last.Visible = True
          Navigator.Buttons.Insert.Visible = True
          Navigator.Buttons.Append.Visible = False
          Navigator.Buttons.Delete.Visible = True
          Navigator.Buttons.Edit.Visible = True
          Navigator.Buttons.Post.Visible = True
          Navigator.Buttons.Cancel.Visible = True
          Navigator.Buttons.Refresh.Visible = True
          Navigator.Buttons.SaveBookmark.Visible = True
          Navigator.Buttons.GotoBookmark.Visible = True
          Navigator.Buttons.Filter.Visible = True
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCanFocusRecord = gvWoodMainCanFocusRecord
          OnEditing = gvFinishMainEditing
          OnEditKeyDown = gvWoodMainEditKeyDown
          DataController.DataSource = dsFinishMain
          DataController.KeyFieldNames = 'ID'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          Filtering.ColumnFilteredItemsList = True
          NewItemRow.InfoText = 'Add new type'
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.IncSearch = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsData.Appending = True
          OptionsData.Inserting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          OnColumnHeaderClick = gvWoodMainColumnHeaderClick
          object gvFinishMainID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            Visible = False
          end
          object gvFinishMainOptionsID: TcxGridDBColumn
            DataBinding.FieldName = 'OptionsID'
            DataBinding.IsNullValueType = True
            Visible = False
          end
          object gvFinishMainFinish: TcxGridDBColumn
            Caption = 'Finish Type:'
            DataBinding.FieldName = 'Finish'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsEditList
            Properties.KeyFieldNames = 'Finish'
            Properties.ListColumns = <
              item
                FieldName = 'Finish'
              end>
            Properties.ListSource = dsFinish
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = gvFinishMain
        end
      end
    end
  end
  object pnlVendor: TJvCaptionPanel
    Left = 0
    Top = 466
    Width = 640
    Height = 190
    Align = alTop
    Buttons = []
    Caption = 'Manufacturer/Distributor Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 3
    object lblVendor: TLabel
      Left = 32
      Top = 29
      Width = 65
      Height = 13
      Caption = 'Manufacturer'
    end
    object lblVendorDesc: TLabel
      Left = 22
      Top = 108
      Width = 78
      Height = 13
      Alignment = taRightJustify
      Caption = 'Item Description'
    end
    object lblVendorPart: TLabel
      Left = 397
      Top = 29
      Width = 41
      Height = 13
      Caption = 'Mfg Part'
    end
    object Label6: TLabel
      Left = 47
      Top = 56
      Width = 50
      Height = 13
      Caption = 'Distributor'
    end
    object Label7: TLabel
      Left = 24
      Top = 83
      Width = 73
      Height = 13
      Caption = 'Item Lead Time'
    end
    object Label8: TLabel
      Left = 236
      Top = 83
      Width = 76
      Height = 13
      Caption = 'Dist. Stock Item'
    end
    object Label9: TLabel
      Left = 457
      Top = 57
      Width = 47
      Height = 13
      Caption = 'Item Cost'
    end
    object Label10: TLabel
      Left = 413
      Top = 83
      Width = 91
      Height = 13
      Caption = 'Item Cost Updated'
    end
    object edVendorPart: TcxDBTextEdit
      Left = 443
      Top = 26
      DataBinding.DataField = 'VendorPartNum'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 170
    end
    object memVendorDesc: TcxDBMemo
      Left = 103
      Top = 107
      DataBinding.DataField = 'VendorDescription'
      DataBinding.DataSource = dsOptions
      TabOrder = 7
      Height = 68
      Width = 510
    end
    object edVendor: TcxDBTextEdit
      Left = 103
      Top = 26
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 261
    end
    object edDist: TcxDBTextEdit
      Left = 103
      Top = 53
      DataBinding.DataField = 'Distributor'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 261
    end
    object edDistLeadTime: TcxDBTextEdit
      Left = 103
      Top = 80
      DataBinding.DataField = 'Dist_LeadTime'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 120
    end
    object cbDistStock: TcxDBComboBox
      Left = 314
      Top = 80
      DataBinding.DataField = 'Dist_Stock'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'YES'
        'NO')
      TabOrder = 3
      Width = 50
    end
    object edDistCost: TcxDBTextEdit
      Left = 510
      Top = 53
      DataBinding.DataField = 'Dist_Cost'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 103
    end
    object edDistCostDate: TcxDBDateEdit
      Left = 510
      Top = 80
      DataBinding.DataField = 'Dist_CostDate'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      TabOrder = 6
      Width = 103
    end
  end
  object pnlMisc: TJvCaptionPanel
    Left = 0
    Top = 656
    Width = 640
    Height = 161
    Align = alClient
    Buttons = []
    Caption = 'PCT Misc. Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    object lblPCTMatCost: TLabel
      Left = 22
      Top = 39
      Width = 85
      Height = 13
      Alignment = taRightJustify
      Caption = 'PCT Material Cost'
    end
    object lblPCTLaborCost: TLabel
      Left = 33
      Top = 66
      Width = 74
      Height = 13
      Caption = 'PCT Labor Cost'
    end
    object lblDiscontinued: TLabel
      Left = 46
      Top = 93
      Width = 61
      Height = 13
      Caption = 'Discontinued'
    end
    object Label4: TLabel
      Left = 18
      Top = 120
      Width = 89
      Height = 13
      Caption = 'PCT Price Updated'
    end
    object lblTips: TLabel
      Left = 226
      Top = 21
      Width = 63
      Height = 13
      Caption = 'Tips && Tricks:'
    end
    object edPCTMatCost: TcxDBTextEdit
      Left = 113
      Top = 36
      DataBinding.DataField = 'PCTMaterialCost'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 103
    end
    object edPCTLaborCost: TcxDBTextEdit
      Left = 113
      Top = 63
      DataBinding.DataField = 'PCTLaborCost'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 103
    end
    object cbDiscontinued: TcxDBDateEdit
      Left = 113
      Top = 90
      DataBinding.DataField = 'Discontinued'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      TabOrder = 2
      Width = 103
    end
    object cbPriceUpdated: TcxDBDateEdit
      Left = 113
      Top = 117
      DataBinding.DataField = 'PriceUpdated'
      DataBinding.DataSource = dsOptions
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      TabOrder = 3
      Width = 103
    end
    object memTips: TcxDBRichEdit
      Left = 226
      Top = 36
      DataBinding.DataField = 'Tips'
      DataBinding.DataSource = dsOptions
      ParentShowHint = False
      PopupMenu = popRichEdits
      Properties.ReadOnly = False
      ShowHint = False
      TabOrder = 4
      Height = 102
      Width = 387
    end
  end
  object popRichEdits: TPopupMenu
    Left = 454
    Top = 643
    object mitmFormatText: TMenuItem
      Caption = 'Format Text'
      OnClick = mitmFormatTextClick
    end
  end
  object FontDialog1: TFontDialog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Left = 386
    Top = 654
  end
  object datOptions: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datOptionsNewRecord
    CommandText = 'SELECT *'#13#10'FROM OptionsPricing'#13#10'WHERE OPID = :OPID'
    Parameters = <
      item
        Name = 'OPID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 1190000c
      end>
    Left = 345
    Top = 143
  end
  object datWoodMain: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datWoodMainNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM OptionsPricing_WoodMain'#13#10'WHERE OptionsID = :Opti' +
      'onsID'
    Parameters = <
      item
        Name = 'OptionsID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '119'
      end>
    Left = 456
    Top = 287
  end
  object datFinishMain: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datFinishMainNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM OptionsPricing_FinishMain'#13#10'WHERE OptionsID = :Op' +
      'tionsID'
    Parameters = <
      item
        Name = 'OptionsID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '119'
      end>
    Left = 544
    Top = 287
  end
  object dsOptions: TDataSource
    DataSet = datOptions
    Left = 345
    Top = 191
  end
  object dsWoodMain: TDataSource
    DataSet = datWoodMain
    Left = 456
    Top = 335
  end
  object dsFinishMain: TDataSource
    DataSet = datFinishMain
    Left = 544
    Top = 335
  end
  object qryWood: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM OptionsPricing_Wood'#13#10'ORDER BY Wood'
    Parameters = <>
    Left = 312
    Top = 483
  end
  object qryFinish: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM OptionsPricing_Finish'#13#10'ORDER BY Finish'
    Parameters = <>
    Left = 384
    Top = 483
  end
  object dsWood: TDataSource
    DataSet = qryWood
    Left = 312
    Top = 547
  end
  object dsFinish: TDataSource
    DataSet = qryFinish
    Left = 384
    Top = 547
  end
  object qryType: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM OptionsPricing_Type '#13#10'ORDER BY Type'
    Parameters = <>
    Left = 185
    Top = 87
  end
  object qryCategory: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM OptionsPricing_Category '#13#10'WHERE OP_TypeID = :Typ' +
      'e'#13#10'ORDER BY OP_Category'#13#10
    DataSource = dsType
    IndexFieldNames = 'OP_TypeID'
    MasterFields = 'Type'
    Parameters = <
      item
        Name = 'Type'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 'Upgrades'
      end>
    Left = 249
    Top = 87
  end
  object dsType: TDataSource
    DataSet = qryType
    Left = 185
    Top = 143
  end
  object dsCategory: TDataSource
    DataSet = qryCategory
    Left = 249
    Top = 143
  end
  object alDB: TActionList
    Images = dmOptionsPricing.imgList
    OnUpdate = alDBUpdate
    Left = 360
    Top = 80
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
end
