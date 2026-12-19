object frmMTOItems: TfrmMTOItems
  Left = 0
  Top = 0
  Caption = 'MTO Items'
  ClientHeight = 798
  ClientWidth = 868
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 868
    Height = 89
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 46
      Top = 24
      Caption = 'Job #'
      TabOrder = 0
    end
    object edtJobNum: TcxTextEdit
      Left = 84
      Top = 23
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Text = '62576'
      Width = 65
    end
    object edtPart: TcxTextEdit
      Left = 192
      Top = 23
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 45
    end
    object cxLabel2: TcxLabel
      Left = 161
      Top = 24
      Caption = 'Part'
      TabOrder = 3
    end
    object btnGetJob: TcxButton
      Left = 256
      Top = 22
      Width = 75
      Height = 25
      Caption = 'Get Job'
      TabOrder = 4
      OnClick = btnGetJobClick
    end
    object edtJobName: TcxDBTextEdit
      Left = 84
      Top = 52
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 200
    end
    object cxLabel3: TcxLabel
      Left = 21
      Top = 53
      Caption = 'Job Name'
      TabOrder = 6
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 89
    Width = 868
    Height = 86
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Filters'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel6: TcxLabel
      Left = 9
      Top = 25
      Caption = 'Main Category'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 91
    end
    object cxLabel7: TcxLabel
      Left = 312
      Top = 23
      Caption = 'Sub Category'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 387
    end
    object edtPartNumber: TcxTextEdit
      Left = 97
      Top = 52
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      OnKeyDown = edtPartNumberKeyDown
      Width = 121
    end
    object cxLabel4: TcxLabel
      Left = 56
      Top = 53
      Caption = 'Part #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 91
    end
    object cxLabel5: TcxLabel
      Left = 291
      Top = 53
      Caption = 'Part Description'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 379
    end
    object edtPartDescription: TcxTextEdit
      Left = 393
      Top = 52
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      OnKeyDown = edtPartNumberKeyDown
      Width = 121
    end
    object cbMainCategory: TcxLookupComboBox
      Left = 97
      Top = 23
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMainCategories
      Properties.OnCloseUp = cbMainCategoryPropertiesCloseUp
      TabOrder = 1
      Width = 200
    end
    object cbSubCategory: TcxLookupComboBox
      Left = 393
      Top = 23
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'SubCategoryID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSubCategories
      Properties.OnCloseUp = cbMainCategoryPropertiesCloseUp
      TabOrder = 3
      Width = 200
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 175
    Width = 868
    Height = 256
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Parts'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdParts: TcxGrid
      Left = 1
      Top = 24
      Width = 860
      Height = 225
      Align = alClient
      TabOrder = 0
      object tvParts: TcxGridDBTableView
        OnDblClick = tvPartsDblClick
        OnEditing = tvPartsEditing
        DataController.DataSource = dsParts
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'CVID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPartsPartNumber
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HighlightFixedColumns = True
        Styles.ContentOdd = dmPurchasingItems.styOddRow
        Styles.Header = dmPurchasingItems.styBold
        OnCustomDrawColumnHeader = tvPartsCustomDrawColumnHeader
        object tvPartsCVID: TcxGridDBColumn
          DataBinding.FieldName = 'CVID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPartsMainCategory: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'MainCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPartsSubCategory: TcxGridDBColumn
          Caption = 'Sub Category'
          DataBinding.FieldName = 'SubCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPartsPartNumber: TcxGridDBColumn
          Caption = 'Part #'
          DataBinding.FieldName = 'PartNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 167
        end
        object tvPartsPartName: TcxGridDBColumn
          Caption = 'Part Name'
          DataBinding.FieldName = 'PartName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 180
        end
        object tvPartsPartDescription: TcxGridDBColumn
          Caption = 'Part Description'
          DataBinding.FieldName = 'PartDescription'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 303
        end
        object tvPartsUOM: TcxGridDBColumn
          DataBinding.FieldName = 'UOM'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPartsVendorSKU: TcxGridDBColumn
          DataBinding.FieldName = 'VendorSKU'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPartsVendorItemDescription: TcxGridDBColumn
          DataBinding.FieldName = 'VendorItemDescription'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPartsAdd: TcxGridDBColumn
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Add to MTO'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvPartsColumn1PropertiesButtonClick
          Width = 88
        end
      end
      object lvParts: TcxGridLevel
        GridView = tvParts
      end
    end
  end
  object JvCaptionPanel4: TJvCaptionPanel
    Left = 0
    Top = 431
    Width = 868
    Height = 367
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'MTO Items'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdMTOItems: TcxGrid
      Left = 1
      Top = 24
      Width = 860
      Height = 336
      Align = alClient
      TabOrder = 0
      object tvMTOItems: TcxGridDBTableView
        OnEditing = tvMTOItemsEditing
        DataController.DataSource = dsCVMTOItems
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'CVID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skSum
            Column = tvMTOItemsQty
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvMTOItemsPartNumber
          end>
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPurchasingItems.styOddRow
        Styles.Header = dmPurchasingItems.styBold
        OnCustomDrawColumnHeader = tvMTOItemsCustomDrawColumnHeader
        object tvMTOItemsCVID: TcxGridDBColumn
          DataBinding.FieldName = 'CVID'
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 65
        end
        object tvMTOItemsPartNumber: TcxGridDBColumn
          Caption = 'Part #'
          DataBinding.FieldName = 'PartNumber'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 205
        end
        object tvMTOItemsPartDescription: TcxGridDBColumn
          Caption = 'Part Description'
          DataBinding.FieldName = 'PartDescription'
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 311
        end
        object tvMTOItemsQty: TcxGridDBColumn
          DataBinding.FieldName = 'Qty'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 77
        end
        object tvMTOItemsUnit: TcxGridDBColumn
          DataBinding.FieldName = 'Unit'
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 80
        end
        object tvMTOItemsSource: TcxGridDBColumn
          DataBinding.FieldName = 'Source'
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 65
        end
      end
      object lvMTOItems: TcxGridLevel
        GridView = tvMTOItems
      end
    end
  end
  object qryJobInfo: TFDQuery
    Connection = dmPurchasingItems.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',JobNum'
      #9',Part'
      #9',Job_Name'
      'FROM PCJobData'
      'WHERE JobNum = :JobNum'
      #9'AND Part = :Part')
    Left = 456
    Top = 32
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PART'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 488
    Top = 32
  end
  object qryMainCategories: TFDQuery
    Connection = dmPurchasingItems.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MTOItemMainCategories'
      'UNION ALL'
      'SELECT -1, '#39' * All * '#39
      'ORDER BY Description')
    Left = 760
    Top = 121
  end
  object dsMainCategories: TDataSource
    DataSet = qryMainCategories
    Left = 792
    Top = 121
  end
  object qrySubCategories: TFDQuery
    MasterSource = dsMainCategories
    MasterFields = 'ID'
    Connection = dmPurchasingItems.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM'
      #9'(SELECT *'
      #9'FROM MTOItemSubCategories'
      #9'UNION ALL'
      #9'SELECT -1, -1, '#39' * All * '#39
      #9') SC'
      'WHERE SC.MainCategoryID = :ID'
      'ORDER BY Description')
    Left = 760
    Top = 153
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSubCategories: TDataSource
    DataSet = qrySubCategories
    Left = 792
    Top = 153
  end
  object qryParts: TFDQuery
    Filtered = True
    FilterOptions = [foCaseInsensitive]
    Filter = 'PartName = '#39'?'#39
    Connection = dmPurchasingItems.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT I.CVID'
      #9',MC.Description AS MainCategory'
      #9',SC.Description AS SubCategory'
      #9',I.PartNumber'
      #9',I.PartName'
      #9',I.PartDescription'
      #9',I.UOM'
      #9',VI.ItemSKU AS VendorSKU'
      #9',VI.Description AS VendorItemDescription'
      'FROM MTOItems I'
      
        #9'LEFT OUTER JOIN MTOItemsManufacturers M ON M.ID = I.Manufacture' +
        'rID'
      
        #9'LEFT OUTER JOIN MTOItemMainCategories MC ON MC.ID = I.MainCateg' +
        'oryID'
      
        #9'LEFT OUTER JOIN MTOItemSubCategories SC ON SC.MainCategoryID = ' +
        'I.MainCategoryID AND SC.SubCategoryID = I.SubCategoryID'
      #9'LEFT OUTER JOIN MTOVendorItems VI ON VI.CVID = I.CVID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = VI.VendorID')
    Left = 456
    Top = 296
  end
  object dsParts: TDataSource
    DataSet = qryParts
    Left = 488
    Top = 296
  end
  object datCVMTOItems: TFDQuery
    CachedUpdates = True
    Connection = dmPurchasingItems.conMPCS
    SQL.Strings = (
      'DECLARE @JOBNUM INT = :JobNum'
      'DECLARE @PART VARCHAR(10) = :Part'
      'DECLARE @JOBID INT'
      
        'SET @JOBID = (SELECT ID FROM mpcs.dbo.PCJobData WHERE Jobnum =@J' +
        'OBNUM AND Part = @PART)'
      ''
      'SELECT D.CVID'
      '    ,D.Name AS PartNumber'
      '    ,D.Description AS PartDescription'
      '    ,0 AS Qty'
      '    ,D.Unit'
      '    ,'#39'CV'#39' AS [Source]'
      'FROM [CabinetVisionData].[dbo].[MTOData] D'
      'WHERE JobNumber = @JOBNUM'
      '    AND JobPart = @PART'
      'UNION ALL'
      'SELECT MO.ID'
      '    ,MO.PartNum'
      '    ,MO.PartDescription'
      '    ,MO.Qty'
      '    ,MO.UOM'
      '    ,'#39'MTO'#39' AS [Source]'
      'FROM MTO M'
      '    INNER JOIN MTO_Orders MO ON MO.MTO_ID = M.ID'
      'WHERE JobID = @JOBID'
      ''
      ''
      '')
    Left = 572
    Top = 572
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PART'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    object datCVMTOItemsCVID: TFMTBCDField
      FieldName = 'CVID'
      Origin = 'CVID'
      Precision = 18
      Size = 0
    end
    object datCVMTOItemsPartNumber: TWideStringField
      FieldName = 'PartNumber'
      Origin = 'PartNumber'
      Size = 100
    end
    object datCVMTOItemsPartDescription: TWideStringField
      FieldName = 'PartDescription'
      Origin = 'PartDescription'
      Size = 500
    end
    object datCVMTOItemsQty: TFloatField
      FieldName = 'Qty'
      Origin = 'Qty'
    end
    object datCVMTOItemsUnit: TWideStringField
      FieldName = 'Unit'
      Origin = 'Unit'
      Size = 100
    end
    object datCVMTOItemsSource: TStringField
      FieldName = 'Source'
      Origin = 'Source'
      Size = 4
    end
  end
  object dsCVMTOItems: TDataSource
    DataSet = datCVMTOItems
    Left = 612
    Top = 572
  end
end
