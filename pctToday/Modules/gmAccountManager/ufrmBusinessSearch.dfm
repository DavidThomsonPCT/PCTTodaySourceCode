object frmBusinessSearch: TfrmBusinessSearch
  Left = 0
  Top = 0
  Caption = 'Find Business'
  ClientHeight = 656
  ClientWidth = 1154
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlSearch: TJvCaptionPanel
    Left = 0
    Top = 109
    Width = 1154
    Height = 71
    Align = alTop
    Buttons = []
    Caption = 'Find Contractor'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 31
      Top = 21
      Width = 43
      Height = 13
      Alignment = taRightJustify
      Caption = 'License#'
    end
    object Label2: TLabel
      Left = 548
      Top = 21
      Width = 71
      Height = 13
      Alignment = taRightJustify
      Caption = 'Business Name'
    end
    object Label3: TLabel
      Left = 810
      Top = 21
      Width = 68
      Height = 13
      Alignment = taRightJustify
      Caption = 'Business Type'
    end
    object Label4: TLabel
      Left = 364
      Top = 21
      Width = 60
      Height = 13
      Caption = 'Street Name'
    end
    object Label5: TLabel
      Left = 151
      Top = 21
      Width = 19
      Height = 13
      Caption = 'City'
    end
    object Label6: TLabel
      Left = 249
      Top = 21
      Width = 29
      Height = 13
      Caption = 'Str. #'
    end
    object Label7: TLabel
      Left = 697
      Top = 21
      Width = 69
      Height = 13
      Alignment = taRightJustify
      Caption = 'Owner'#39's Name'
    end
    object edtBusinessName: TcxTextEdit
      Left = 496
      Top = 37
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtBusinessNamePropertiesChange
      TabOrder = 4
      TextHint = 'Enter Business Name'
      OnExit = edtStreetNumberExit
      Width = 174
    end
    object edtOwner: TcxTextEdit
      Left = 672
      Top = 37
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtOwnerPropertiesChange
      TabOrder = 5
      TextHint = 'Enter Owner'#39's Name'
      OnExit = edtOwnerExit
      OnKeyDown = edtLicenseNumberKeyDown
      Width = 121
    end
    object edtAddress: TcxTextEdit
      Left = 297
      Top = 37
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtAddressPropertiesChange
      TabOrder = 3
      TextHint = 'Enter partial Address'
      OnExit = edtStreetNumberExit
      OnKeyDown = edtAddressKeyDown
      Width = 197
    end
    object edtCity: TcxLookupComboBox
      Left = 98
      Top = 37
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.KeyFieldNames = 'City'
      Properties.ListColumns = <
        item
          FieldName = 'City'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCities
      Properties.OnChange = edtCityPropertiesChange
      Properties.OnCloseUp = edtCityPropertiesCloseUp
      TabOrder = 1
      OnExit = edtCityPropertiesCloseUp
      Width = 132
    end
    object edtStreetNumber: TcxTextEdit
      Left = 231
      Top = 37
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtStreetNumberPropertiesChange
      TabOrder = 2
      TextHint = 'Enter Str. #'
      OnExit = edtStreetNumberExit
      OnKeyDown = edtLicenseNumberKeyDown
      Width = 64
    end
    object cbBusinessType: TcxLookupComboBox
      Left = 795
      Top = 37
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBusinessType
      Properties.OnCloseUp = cbBusinessTypePropertiesCloseUp
      TabOrder = 6
      Width = 106
    end
    object btnClearSearch: TButton
      Left = 920
      Top = 35
      Width = 75
      Height = 25
      Caption = 'Clear Search'
      TabOrder = 7
      OnClick = btnClearSearchClick
    end
    object edtLicenseNumber: TcxTextEdit
      Left = 8
      Top = 37
      TabOrder = 0
      OnExit = edtLicenseNumberExit
      OnKeyDown = edtLicenseNumberKeyDown
      Width = 89
    end
    object cbRemove: TCheckBox
      Left = 1014
      Top = 31
      Width = 91
      Height = 31
      Hint = 'Removes Spaces, Commas and Periods'
      Caption = 'Smart Search'
      Checked = True
      ParentShowHint = False
      ShowHint = True
      State = cbChecked
      TabOrder = 8
      Visible = False
      WordWrap = True
      OnClick = cbRemoveClick
    end
  end
  object pnlContractors: TJvCaptionPanel
    Left = 0
    Top = 180
    Width = 1154
    Height = 476
    Align = alClient
    Buttons = []
    Caption = 'Contractor Results'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdContractors: TcxGrid
      Left = 1
      Top = 24
      Width = 1146
      Height = 445
      Align = alClient
      TabOrder = 0
      object tvContractors: TcxGridDBTableView
        OnDblClick = tvContractorsDblClick
        OnEditing = tvContractorsEditing
        DataController.DataSource = dsContractors
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvContractorsLicenseNumber
          end>
        DataController.OnCompare = tvContractorsDataControllerCompare
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccountManager.styOddRow
        OnCustomDrawColumnHeader = tvContractorsCustomDrawColumnHeader
        object tvContractorsID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvContractorsLicenseNumber: TcxGridDBColumn
          Caption = 'License#'
          DataBinding.FieldName = 'LicenseNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 87
        end
        object tvContractorsCity: TcxGridDBColumn
          DataBinding.FieldName = 'City'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvContractorsStreetNumber: TcxGridDBColumn
          Caption = 'Street #'
          DataBinding.FieldName = 'Street_Number'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 71
        end
        object tvContractorsMainAddress: TcxGridDBColumn
          Caption = 'Street name'
          DataBinding.FieldName = 'MainAddress'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvContractorsName: TcxGridDBColumn
          Caption = 'Business Name'
          DataBinding.FieldName = 'Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvContractorsOwner: TcxGridDBColumn
          Caption = 'Owner Name'
          DataBinding.FieldName = 'Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvContractorsState: TcxGridDBColumn
          Caption = 'St.'
          DataBinding.FieldName = 'State'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 39
        end
        object tvContractorsZip: TcxGridDBColumn
          DataBinding.FieldName = 'Zip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvContractorsBusinessType: TcxGridDBColumn
          Caption = 'Business Type'
          DataBinding.FieldName = 'Customer_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Nullstring = 'a'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 103
        end
        object tvContractorsAcctStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'ContractorStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 137
        end
        object tvContractorsLinkToPermit: TcxGridDBColumn
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Link To Permit'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvContractorsLinkToPermitPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          Width = 84
          IsCaptionAssigned = True
        end
      end
      object lvContractors: TcxGridLevel
        GridView = tvContractors
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1154
    Height = 41
    Align = alTop
    TabOrder = 2
    object btnAddNewBusiness: TButton
      Left = 24
      Top = 8
      Width = 105
      Height = 25
      Caption = 'Add New Business'
      TabOrder = 0
      OnClick = btnAddNewBusinessClick
    end
    object btnSearchLicense: TButton
      Left = 155
      Top = 8
      Width = 160
      Height = 25
      Hint = 'Go to CA State website'
      Caption = 'Search cslb by License #'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnSearchLicenseClick
    end
    object btnSearchName: TButton
      Left = 338
      Top = 8
      Width = 160
      Height = 25
      Hint = 'Go to CA State website'
      Caption = 'Search cslb by Business Name'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnSearchNameClick
    end
  end
  object pnlPermitInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1154
    Height = 68
    Align = alTop
    Buttons = []
    Caption = 'Permit Contractor Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label8: TLabel
      Left = 31
      Top = 21
      Width = 43
      Height = 13
      Alignment = taRightJustify
      Caption = 'License#'
    end
    object Label9: TLabel
      Left = 152
      Top = 21
      Width = 19
      Height = 13
      Caption = 'City'
    end
    object Label10: TLabel
      Left = 364
      Top = 21
      Width = 60
      Height = 13
      Caption = 'Street Name'
    end
    object Label11: TLabel
      Left = 512
      Top = 21
      Width = 115
      Height = 13
      Alignment = taRightJustify
      Caption = 'Permit Contractor Name'
    end
    object Label12: TLabel
      Left = 697
      Top = 21
      Width = 69
      Height = 13
      Alignment = taRightJustify
      Caption = 'Owner'#39's Name'
    end
    object Label13: TLabel
      Left = 249
      Top = 21
      Width = 29
      Height = 13
      Caption = 'Str. #'
    end
    object edtLicense: TcxDBTextEdit
      Left = 5
      Top = 37
      DataBinding.DataField = 'License'
      DataBinding.DataSource = dsPermitInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      OnDblClick = edtLicenseDblClick
      Width = 92
    end
    object edtContractorCity: TcxDBTextEdit
      Left = 98
      Top = 37
      DataBinding.DataField = 'ContractorCity'
      DataBinding.DataSource = dsPermitInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      OnDblClick = edtContractorCityDblClick
      Width = 132
    end
    object edtContractorStreetName: TcxDBTextEdit
      Left = 297
      Top = 37
      DataBinding.DataField = 'ContractorStreetName'
      DataBinding.DataSource = dsPermitInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      OnDblClick = edtContractorStreetNameDblClick
      Width = 197
    end
    object edtContractorName: TcxDBTextEdit
      Left = 496
      Top = 37
      DataBinding.DataField = 'ContractorName'
      DataBinding.DataSource = dsPermitInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      OnDblClick = edtContractorNameDblClick
      Width = 174
    end
    object edtOwnerName: TcxDBTextEdit
      Left = 672
      Top = 37
      DataBinding.DataField = 'OwnerName'
      DataBinding.DataSource = dsPermitInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      OnDblClick = edtOwnerNameDblClick
      Width = 121
    end
    object edtContractorStreetNumber: TcxDBTextEdit
      Left = 231
      Top = 37
      DataBinding.DataField = 'ContractorStreetNumber'
      DataBinding.DataSource = dsPermitInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      OnDblClick = edtContractorStreetNumberDblClick
      Width = 64
    end
  end
  object dsContractors: TDataSource
    DataSet = qryContractors
    Left = 216
    Top = 296
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 336
    Top = 289
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 120
    Top = 294
  end
  object dsPermitInfo: TDataSource
    DataSet = qryPermitInfo
    Left = 616
    Top = 336
  end
  object dsBusinessType: TDataSource
    DataSet = qryBusinessType
    Left = 800
    Top = 305
  end
  object qryCities: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Cities')
    Left = 120
    Top = 244
  end
  object qryContractors: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @SPACES BIT'#9#9'= :Spaces'
      'DECLARE @LICENSE VARCHAR(50)'#9'= :License'
      'DECLARE @NAME VARCHAR(50)'#9'= :Name'
      'DECLARE @STRNUMBER VARCHAR(50)'#9'= :StrNumber'
      'DECLARE @ADDRESS VARCHAR(50)'#9'= :Address'
      'DECLARE @City VARCHAR(50)'#9'= :City'
      'DECLARE @OWNER VARCHAR(50)'#9'= :Owner'
      ''
      'DECLARE @SQL VARCHAR(MAX)'
      'DECLARE @WHERETABLE TABLE (WhereRecord VARCHAR(MAX))'
      'DECLARE @WHERELIST VARCHAR(MAX)'
      ''
      'SET @LICENSE = dbo.NumericOnly(@LICENSE)'
      ''
      'SET @SQL = '
      #9#9#39'SELECT '#39'+'
      #9#9#39#9'C.ID '#39'+'
      #9#9#39#9',C.LicenseNumber '#39'+'
      #9#9#39#9',C.Name '#39'+'
      #9#9#39#9',C.Street_Number '#39'+'
      
        #9#9#39#9',ISNULL(RTRIM(LTRIM(C.Street_Name)),'#39#39#39#39')+'#39#39' '#39#39'+ISNULL(RTRIM' +
        '(LTRIM(C.Address2)),'#39#39#39#39') AS MainAddress '#39'+'
      #9#9#39#9',C.City '#39'+'
      #9#9#39#9',C.State '#39'+'
      #9#9#39#9',C.Zip '#39'+'
      #9#9#39#9',C.Owner '#39'+'
      #9#9#39#9',C.Customer_Type '#39'+'
      #9#9#39#9',S.ContractorStatus '#39'+'
      #9#9#39'FROM Contractor C '#39' +'
      
        #9#9#39#9'LEFT OUTER JOIN vContractorStatusStage S ON S.ContractorID =' +
        ' C.ID '#39
      '   '
      ''
      'IF LEN(@LICENSE) > 0'
      'BEGIN'
      #9'IF @SPACES = 1'
      #9'BEGIN'
      
        #9#9'INSERT INTO @WHERETABLE VALUES ('#39'REPLACE(REPLACE(REPLACE(C.Lic' +
        'enseNumber,'#39#39' '#39#39','#39#39#39#39'),'#39#39','#39#39','#39#39#39#39'),'#39#39'.'#39#39','#39#39#39#39')  = '#39#39#39'+@LICENSE+'#39 +
        #39#39#39')'
      #9'END'
      #9'ELSE'
      #9'BEGIN'
      
        #9#9'INSERT INTO @WHERETABLE VALUES ('#39'C.LicenseNumber = '#39#39#39'+@LICENS' +
        'E+'#39#39#39#39')'
      #9'END'
      'END'
      ''
      'IF LEN(@NAME) > 0'
      'BEGIN'
      #9'IF @SPACES = 1'
      #9'BEGIN'
      
        #9#9'INSERT INTO @WHERETABLE VALUES ('#39'REPLACE(REPLACE(REPLACE(C.Nam' +
        'e,'#39#39' '#39#39','#39#39#39#39'),'#39#39','#39#39','#39#39#39#39'),'#39#39'.'#39#39','#39#39#39#39')  LIKE '#39#39'%'#39'+@NAME+'#39'%'#39#39#39')'
      #9'END'
      #9'ELSE'
      #9'BEGIN '
      #9#9'INSERT INTO @WHERETABLE VALUES ('#39'C.Name LIKE '#39#39'%'#39'+@NAME+'#39'%'#39#39#39')'
      #9'END'
      'END'
      ''
      'IF LEN(@OWNER) > 0'
      'BEGIN'
      #9'IF @SPACES = 1'
      #9'BEGIN'
      
        #9#9'INSERT INTO @WHERETABLE VALUES ('#39'REPLACE(REPLACE(REPLACE(C.Own' +
        'er,'#39#39' '#39#39','#39#39#39#39'),'#39#39','#39#39','#39#39#39#39'),'#39#39'.'#39#39','#39#39#39#39')  LIKE '#39#39'%'#39'+@OWNER+'#39'%'#39#39#39')'
      #9'END'
      #9'ELSE'
      #9'BEGIN'
      
        #9#9'INSERT INTO @WHERETABLE VALUES ('#39'C.Owner LIKE '#39#39'%'#39'+@OWNER+'#39'%'#39#39 +
        #39')'
      #9'END'
      'END'
      ''
      'IF LEN(@STRNUMBER) > 0'
      'BEGIN'
      #9'IF @SPACES = 1'
      #9'BEGIN'
      
        #9#9'INSERT INTO @WHERETABLE VALUES ('#39'REPLACE(REPLACE(REPLACE(C.Str' +
        'eet_Number,'#39#39' '#39#39','#39#39#39#39'),'#39#39','#39#39','#39#39#39#39'),'#39#39'.'#39#39','#39#39#39#39')  LIKE '#39#39'%'#39'+@STRNU' +
        'MBER+'#39'%'#39#39#39')'
      #9'END'
      #9'ELSE'
      #9'BEGIN'
      
        #9#9'INSERT INTO @WHERETABLE VALUES ('#39'C.Street_Number LIKE '#39#39#39'+@STR' +
        'NUMBER+'#39#39#39#39')'
      #9'END'
      'END'
      ''
      'IF LEN(@ADDRESS) > 0'
      'BEGIN'
      #9'IF @SPACES = 1'
      #9'BEGIN'
      
        #9#9'INSERT INTO @WHERETABLE VALUES ('#39'REPLACE(REPLACE(REPLACE(C.Str' +
        'eet_Name,'#39#39' '#39#39','#39#39#39#39'),'#39#39','#39#39','#39#39#39#39'),'#39#39'.'#39#39','#39#39#39#39')  LIKE '#39#39'%'#39'+@ADDRESS' +
        '+'#39'%'#39#39#39')'
      #9'END'
      #9'ELSE'
      #9'BEGIN'
      
        #9#9'INSERT INTO @WHERETABLE VALUES ('#39'ISNULL(RTRIM(LTRIM(C.Street_N' +
        'ame)),'#39#39#39#39')+ISNULL(RTRIM(LTRIM(Address2)),'#39#39#39#39') LIKE '#39#39#39'+@ADDRES' +
        'S+'#39'%'#39#39#39')'
      #9'END'
      'END'
      ''
      'IF LEN(@CITY) > 0'
      'BEGIN'
      #9'IF @SPACES = 1'
      #9'BEGIN'
      
        #9#9'INSERT INTO @WHERETABLE VALUES ('#39'REPLACE(REPLACE(REPLACE(C.Cit' +
        'y,'#39#39' '#39#39','#39#39#39#39'),'#39#39','#39#39','#39#39#39#39'),'#39#39'.'#39#39','#39#39#39#39')  LIKE '#39#39'%'#39'+@CITY+'#39'%'#39#39#39')'
      #9'END'
      #9'ELSE'
      #9'BEGIN'
      #9#9'INSERT INTO @WHERETABLE VALUES ('#39'C.City LIKE '#39#39#39'+@CITY+'#39#39#39#39')'
      #9'END'
      'END'
      ''
      'SELECT @WHERELIST = '#39#39
      'SELECT @WHERELIST = CASE @WHERELIST'
      #9'WHEN '#39#39' THEN ISNULL(WhereRecord, '#39#39')'
      #9'ELSE @WHERELIST + '#39' AND '#39' + ISNULL(WhereRecord, '#39#39')'
      #9'END'
      'FROM @WHERETABLE'
      ''
      'IF LEN(@WHERELIST) > 0'
      'BEGIN'
      #9'SET @SQL = @SQL +CHAR(13)+ '#39' WHERE '#39' + @WHERELIST ;'
      'END'
      ''
      'EXEC (@SQL)')
    Left = 216
    Top = 244
    ParamData = <
      item
        Name = 'SPACES'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LICENSE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STRNUMBER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ADDRESS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CITY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OWNER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryCSLB: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Value'
      'FROM SystemValues'
      'WHERE Name = :Name')
    Left = 488
    Top = 252
    ParamData = <
      item
        Name = 'NAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryPermitInfo: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',License'
      #9',ContractorCity'
      #9',ContractorStreetNumber'
      #9',ContractorStreetName'
      #9',ContractorName'
      #9',OwnerFirstName+'#39' '#39'+OwnerLastName AS OwnerName'
      'FROM jobLeads.dbo.Permits'
      'WHERE ID = :PermitID')
    Left = 616
    Top = 284
    ParamData = <
      item
        Name = 'PERMITID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryBusinessType: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, Description'
      'FROM BusinessType'
      'ORDER BY Description')
    Left = 800
    Top = 260
  end
end
