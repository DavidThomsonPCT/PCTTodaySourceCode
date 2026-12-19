object frmCompanyOptionsDEF: TfrmCompanyOptionsDEF
  Left = 2104
  Top = 53
  Caption = 'Company Options'
  ClientHeight = 327
  ClientWidth = 825
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlCompanyOptions: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 825
    Height = 285
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Option'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label2: TLabel
      Left = 41
      Top = 27
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Option Code'
      FocusControl = edtOptionCode
    end
    object Label3: TLabel
      Left = 46
      Top = 135
      Width = 55
      Height = 13
      Alignment = taRightJustify
      Caption = 'Descripition'
      FocusControl = edtDescription
    end
    object Label4: TLabel
      Left = 16
      Top = 54
      Width = 85
      Height = 13
      Alignment = taRightJustify
      Caption = 'General Category'
    end
    object Label6: TLabel
      Left = 35
      Top = 107
      Width = 66
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sub Category'
    end
    object Label7: TLabel
      Left = 31
      Top = 81
      Width = 70
      Height = 13
      Alignment = taRightJustify
      Caption = 'Main Category'
    end
    object Label1: TLabel
      Left = 520
      Top = 27
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged Date'
      FocusControl = edtOptionCode
    end
    object Label5: TLabel
      Left = 708
      Top = 27
      Width = 12
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
      FocusControl = edtOptionCode
    end
    object Label8: TLabel
      Left = 516
      Top = 54
      Width = 65
      Height = 13
      Alignment = taRightJustify
      Caption = 'Inactive Date'
      FocusControl = edtOptionCode
    end
    object Label9: TLabel
      Left = 62
      Top = 162
      Width = 39
      Height = 13
      Alignment = taRightJustify
      Caption = 'Purpose'
      FocusControl = edtDescription
    end
    object edtOptionCode: TcxDBTextEdit
      Left = 107
      Top = 24
      DataBinding.DataField = 'OptionCode'
      DataBinding.DataSource = dsOption
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 300
    end
    object edtDescription: TcxDBTextEdit
      Left = 107
      Top = 132
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsOption
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 374
    end
    object cbGeneralCategoryID: TcxDBLookupComboBox
      Left = 107
      Top = 51
      DataBinding.DataField = 'GeneralCategoryID'
      DataBinding.DataSource = dsOption
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'GeneralCategoryID'
      Properties.ListColumns = <
        item
          FieldName = 'GeneralCategory'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsGeneral
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 300
    end
    object cbMainCategoryID: TcxDBLookupComboBox
      Left = 107
      Top = 78
      DataBinding.DataField = 'MainCategoryID'
      DataBinding.DataSource = dsOption
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'MainCategoryID'
      Properties.ListColumns = <
        item
          FieldName = 'MainCategory'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMain
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 300
    end
    object cbSubCategoriesID: TcxDBLookupComboBox
      Left = 107
      Top = 105
      DataBinding.DataField = 'CategoriesID'
      DataBinding.DataSource = dsOption
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'SubCategory'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSub
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 300
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 587
      Top = 24
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 95
    end
    object edtInactiveDate: TcxDBDateEdit
      Left = 587
      Top = 51
      DataBinding.DataField = 'InactiveDate'
      DataBinding.DataSource = dsOption
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 95
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 726
      Top = 24
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 80
    end
    object mPurpose: TcxDBMemo
      Left = 107
      Top = 159
      DataBinding.DataField = 'Purpose'
      DataBinding.DataSource = dsOption
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Height = 105
      Width = 575
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 825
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
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object dsOption: TDataSource
    DataSet = datOption
    Left = 552
    Top = 152
  end
  object datOption: TFDQuery
    OnNewRecord = datOptionNewRecord
    Connection = dmCompanyOptions.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM CompanyOptions.dbo.Options'
      'WHERE ID = :OptionID')
    Left = 520
    Top = 153
    ParamData = <
      item
        Name = 'OPTIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryGeneral: TFDQuery
    Connection = dmCompanyOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT'
      #9' AC.GeneralCategoryID'
      #9',GC.Description AS GeneralCategory'
      'FROM CompanyOptions.dbo.OptionsAllCategories AC '
      
        #9'INNER JOIN CompanyOptions.dbo.OptionGeneralCategories GC ON GC.' +
        'ID = AC.GeneralCategoryID'
      'ORDER BY GC.Description')
    Left = 424
    Top = 65
  end
  object dsGeneral: TDataSource
    DataSet = qryGeneral
    Left = 424
    Top = 97
  end
  object qryMain: TFDQuery
    MasterSource = dsGeneral
    MasterFields = 'GeneralCategoryID'
    Connection = dmCompanyOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT '
      #9' AC.GeneralCategoryID'
      #9',AC.MainCategoryID'
      #9',MC.Description AS MainCategory'
      'FROM CompanyOptions.dbo.OptionsAllCategories AC '
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.ID ' +
        '= AC.MainCategoryID'
      'WHERE AC.GeneralCategoryID = :GeneralCategoryID')
    Left = 456
    Top = 65
    ParamData = <
      item
        Name = 'GENERALCATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
  end
  object dsMain: TDataSource
    DataSet = qryMain
    Left = 456
    Top = 97
  end
  object qrySub: TFDQuery
    MasterSource = dsMain
    MasterFields = 'GeneralCategoryID;MainCategoryID'
    Connection = dmCompanyOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'AC.ID'
      #9',AC.GeneralCategoryID'
      #9',AC.MainCategoryID'
      #9',AC.SubCategoryID'
      #9',SC.Description AS SubCategory'
      'FROM CompanyOptions.dbo.OptionsAllCategories AC '
      
        #9'INNER JOIN CompanyOptions.dbo.OptionSubCategories SC ON SC.ID =' +
        ' AC.SubCategoryID'
      
        'WHERE AC.GeneralCategoryID = :GeneralCategoryID AND AC.MainCateg' +
        'oryID = :MainCategoryID')
    Left = 488
    Top = 65
    ParamData = <
      item
        Name = 'GENERALCATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MAINCATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSub: TDataSource
    DataSet = qrySub
    Left = 488
    Top = 97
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
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 13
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
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 13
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
            Action = acNew
            Caption = '&New'
            ImageIndex = 13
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
            Action = acNew
            Caption = '&New'
            ImageIndex = 13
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
    Left = 640
    Top = 136
    StyleName = 'Platform Default'
    object acNew: TAction
      Caption = 'New'
      ImageIndex = 13
      OnExecute = acNewExecute
    end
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
    Left = 184
    Top = 210
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = 'DavidT'
      end>
  end
end
