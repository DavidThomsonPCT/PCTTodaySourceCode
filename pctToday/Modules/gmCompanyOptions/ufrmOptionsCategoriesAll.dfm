object frmOptionsCategoriesAll: TfrmOptionsCategoriesAll
  Left = 0
  Top = 0
  Caption = 'Options Categories'
  ClientHeight = 833
  ClientWidth = 1714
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
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 1714
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object pnlCategories: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 1714
    Height = 791
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Options General Categories, Main Categories and Sub Categories'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdCategories: TcxGrid
      Left = 1
      Top = 24
      Width = 1706
      Height = 760
      Align = alClient
      TabOrder = 0
      object tvCategories: TcxGridDBTableView
        PopupMenu = PopupMenu1
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvCategoriesEditing
        DataController.DataSource = dsAllCategories
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvCategoriesGeneralCategoryID
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvCategoriesCompanyOptions
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvCategoriesGeneralCategoryID
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvCategoriesCompanyOptions
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Options Category'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCompanyOptions.styOddRow
        object tvCategoriesID: TcxGridDBColumn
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
        object tvCategoriesGeneralCategoryID: TcxGridDBColumn
          Caption = 'General Category'
          DataBinding.FieldName = 'GeneralCategoryID'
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
          Properties.ListSource = dsGeneralCategories
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvCategoriesOptionsCategoriesID: TcxGridDBColumn
          Caption = 'Main Categories'
          DataBinding.FieldName = 'MainCategoryID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsMainCategories
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvCategoriesOptionsSubCategoriesID: TcxGridDBColumn
          Caption = 'Sub Categories'
          DataBinding.FieldName = 'SubCategoryID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSubOptions
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvCategoriesPurpose: TcxGridDBColumn
          DataBinding.FieldName = 'Purpose'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 550
        end
        object tvCategoriesCompanyOptions: TcxGridDBColumn
          Caption = '# of Company Options'
          DataBinding.FieldName = 'CompanyOptions'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Properties.ReadOnly = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvCategories: TcxGridLevel
        GridView = tvCategories
      end
    end
  end
  object btnMainCategories: TButton
    Left = 652
    Top = 11
    Width = 155
    Height = 25
    Caption = 'New/Edit Main Category'
    TabOrder = 2
    OnClick = btnMainCategoriesClick
  end
  object btnSubCategories: TButton
    Left = 896
    Top = 11
    Width = 155
    Height = 25
    Caption = 'New/Edit Sub Category'
    TabOrder = 3
    OnClick = btnSubCategoriesClick
  end
  object btnGeneralCategories: TButton
    Left = 408
    Top = 11
    Width = 155
    Height = 25
    Caption = 'New/Edit General Category'
    TabOrder = 4
    OnClick = btnGeneralCategoriesClick
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 10
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 11
          end
          item
            Caption = '-'
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 10
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 10
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 11
          end
          item
            Caption = '-'
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 10
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 11
          end
          item
            Caption = '-'
          end
          item
            Action = btnGold
            ImageIndex = 15
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmCompanyOptions.imgList
    OnUpdate = ActionManager1Update
    Left = 256
    Top = 160
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 10
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 11
      OnExecute = acCancelExecute
    end
    object btnGold: TAction
      ImageIndex = 15
      OnExecute = btnGoldExecute
    end
  end
  object dsAllCategories: TDataSource
    DataSet = datAllCategories
    Left = 96
    Top = 216
  end
  object datAllCategories: TFDQuery
    BeforePost = datAllCategoriesBeforePost
    CachedUpdates = True
    Connection = dmCompanyOptions.conMPCS
    SQL.Strings = (
      'SELECT AC.*'
      
        #9',(SELECT COUNT(*) FROM CompanyOptions.dbo.Options WHERE Categor' +
        'iesID = AC.ID) AS CompanyOptions'
      'FROM CompanyOptions.dbo.OptionsAllCategories AC')
    Left = 96
    Top = 162
  end
  object qryMainCategories: TFDQuery
    Connection = dmCompanyOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.OptionMainCategories'
      'ORDER BY Description')
    Left = 104
    Top = 282
  end
  object dsMainCategories: TDataSource
    DataSet = qryMainCategories
    Left = 104
    Top = 338
  end
  object qrySubOptions: TFDQuery
    Connection = dmCompanyOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.OptionSubCategories'
      'ORDER BY Description')
    Left = 136
    Top = 282
  end
  object dsSubOptions: TDataSource
    DataSet = qrySubOptions
    Left = 136
    Top = 338
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmCompanyOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS TypeCount '
      'FROM CompanyOptions.dbo.OptionsAllCategories'
      'WHERE  GeneralCategoryID = :GeneralCategoryID  '
      #9'AND MainCategoryID = :MainCategoryID '
      #9'AND SubCategoryID = :SubCategoryID')
    Left = 256
    Top = 225
    ParamData = <
      item
        Name = 'GENERALCATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'MAINCATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SUBCATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object qryGeneralCategories: TFDQuery
    Connection = dmCompanyOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.OptionGeneralCategories'
      'ORDER BY Description')
    Left = 72
    Top = 282
  end
  object dsGeneralCategories: TDataSource
    DataSet = qryGeneralCategories
    Left = 72
    Top = 338
  end
  object PopupMenu1: TPopupMenu
    Left = 264
    Top = 354
    object ViewOptions1: TMenuItem
      Caption = 'View Options'
      OnClick = ViewOptions1Click
    end
  end
  object qryAllowOptionsCategories: TFDQuery
    Connection = dmCompanyOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT UserID, ISNULL(AllowOptionsCategories,0) AS AllowOptionsC' +
        'ategories'
      'FROM gasBinder.dbo.Users'
      'WHERE UserID =  :UserID')
    Left = 256
    Top = 282
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = 'DavidT'
      end>
  end
end
