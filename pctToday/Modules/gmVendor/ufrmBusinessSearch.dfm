object frmBusinessSearch: TfrmBusinessSearch
  Left = 0
  Top = 0
  Caption = 'Find Vendor'
  ClientHeight = 656
  ClientWidth = 1574
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlSearch: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1574
    Height = 71
    Align = alTop
    Buttons = []
    Caption = 'Find Vendor'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitTop = 109
    ExplicitWidth = 1154
    object Label2: TLabel
      Left = 120
      Top = 22
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Vendor Name'
    end
    object Label7: TLabel
      Left = 275
      Top = 22
      Width = 38
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contact'
    end
    object edtVendorName: TcxTextEdit
      Left = 76
      Top = 38
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtVendorNamePropertiesChange
      TabOrder = 0
      TextHint = 'Enter Business Name'
      Width = 150
    end
    object edtContact: TcxTextEdit
      Left = 231
      Top = 38
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtContactPropertiesChange
      TabOrder = 1
      TextHint = 'Enter Owner'#39's Name'
      OnExit = edtContactExit
      Width = 125
    end
    object btnClearSearch: TButton
      Left = 408
      Top = 35
      Width = 75
      Height = 25
      Caption = 'Clear Search'
      TabOrder = 2
      OnClick = btnClearSearchClick
    end
    object cbRemove: TCheckBox
      Left = 502
      Top = 31
      Width = 91
      Height = 31
      Hint = 'Removes Spaces, Commas and Periods'
      Caption = 'Smart Search'
      Checked = True
      ParentShowHint = False
      ShowHint = True
      State = cbChecked
      TabOrder = 3
      Visible = False
      WordWrap = True
      OnClick = cbRemoveClick
    end
  end
  object pnlContractors: TJvCaptionPanel
    Left = 0
    Top = 112
    Width = 1574
    Height = 544
    Align = alClient
    Buttons = []
    Caption = 'Vendor Search Results'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitTop = 180
    ExplicitWidth = 1154
    ExplicitHeight = 476
    object grdVendors: TcxGrid
      Left = 1
      Top = 24
      Width = 1566
      Height = 513
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1146
      ExplicitHeight = 445
      object tvVendors: TcxGridDBTableView
        OnDblClick = tvVendorsDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvVendorsEditing
        DataController.DataSource = dsVendors
        DataController.KeyFieldNames = 'VendorID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmVendor.styOddRow
        OnCustomDrawColumnHeader = tvVendorsCustomDrawColumnHeader
        object tvVendorsVendorID: TcxGridDBColumn
          Caption = 'Vendor ID'
          DataBinding.FieldName = 'VendorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvVendorsProductLines: TcxGridDBColumn
          Caption = 'Product Lines'
          DataBinding.FieldName = 'ProductLines'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvVendorsCompanyName: TcxGridDBColumn
          Caption = 'Vendor Name'
          DataBinding.FieldName = 'CompanyName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvVendorsContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvVendorsStreetNumber: TcxGridDBColumn
          Caption = 'Street#'
          DataBinding.FieldName = 'StreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvVendorsStreetName: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'StreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvVendorsSuitePOBox: TcxGridDBColumn
          Caption = 'Suite/PO Box'
          DataBinding.FieldName = 'SuitePOBox'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvVendorsCity: TcxGridDBColumn
          DataBinding.FieldName = 'City'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvVendorsState: TcxGridDBColumn
          DataBinding.FieldName = 'State'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvVendorsZipCode: TcxGridDBColumn
          Caption = 'Zip'
          DataBinding.FieldName = 'ZipCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvVendorsMainPhone: TcxGridDBColumn
          Caption = 'Phone'
          DataBinding.FieldName = 'MainPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvVendorsWebSite: TcxGridDBColumn
          Caption = 'Web Site'
          DataBinding.FieldName = 'WebSite'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvVendorsLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvVendorsLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvVendorsTotalPOAmount: TcxGridDBColumn
          Caption = 'PO Total Amount'
          DataBinding.FieldName = 'TotalPOAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvVendorsPOMaterialAmount: TcxGridDBColumn
          Caption = 'PO Material Amount'
          DataBinding.FieldName = 'POMaterialAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvVendorsPOLaborAmount: TcxGridDBColumn
          Caption = 'PO Labor Amount'
          DataBinding.FieldName = 'POLaborAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
      end
      object lvVendors: TcxGridLevel
        GridView = tvVendors
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1574
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1154
    object btnAddNewBusiness: TButton
      Left = 24
      Top = 8
      Width = 105
      Height = 25
      Caption = 'Add New Vendor'
      TabOrder = 0
      OnClick = btnAddNewBusinessClick
    end
  end
  object qryVendors: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SPACES BIT = :Spaces'#13#10'DECLARE @COMPANYNAME VARCHAR(50) ' +
      '= :CompanyName'#13#10'DECLARE @CONTACT VARCHAR(50) = :Contact'#13#10#13#10'--DEC' +
      'LARE @STRNUMBER VARCHAR(50)'#9'= :StrNumber'#13#10'--DECLARE @ADDRESS VAR' +
      'CHAR(50)'#9'= :Address'#13#10'--DECLARE @City VARCHAR(50)'#9'= :City'#13#10#13#10'DECL' +
      'ARE @SQL VARCHAR(MAX)'#13#10'DECLARE @WHERETABLE TABLE (WhereRecord VA' +
      'RCHAR(MAX))'#13#10'DECLARE @WHERELIST VARCHAR(MAX)'#13#10#13#10'SET @SQL = '#13#10#9#39'S' +
      'ELECT '#13#10#9#9' V.*'#13#10#9#9',VS.TotalPOAmount'#13#10#9#9',VS.POMaterialAmount'#13#10#9#9',' +
      'VS.POLaborAmount'#13#10#9#9',PL.ProductLines'#13#10#9'FROM Vendor V'#13#10#9#9'LEFT OUT' +
      'ER JOIN '#13#10#9#9#9'(SELECT '#13#10#9#9#9#9'PO.VendorID'#13#10#9#9#9#9',SUM(CASE WHEN ISNUL' +
      'L(InstallPO,0) = 0 THEN Amount END) AS POMaterialAmount'#13#10#9#9#9#9',SU' +
      'M(CASE WHEN ISNULL(InstallPO,0) = 1 THEN Amount END) AS POLaborA' +
      'mount'#13#10#9#9#9#9',SUM(Amount) AS TotalPOAmount'#13#10#9#9#9'FROM _MTO_PurchaseO' +
      'rders PO'#13#10#9#9#9'GROUP BY PO.VendorID) VS ON VS.VendorID = V.VendorI' +
      'D '#13#10#9#9'LEFT OUTER JOIN vVendorProductLines PL ON PL.VendorID = v.' +
      'VendorID '#39#13#10#13#10'IF LEN(@COMPANYNAME) > 0'#13#10'BEGIN'#13#10#9'IF @SPACES = 1'#13#10 +
      #9'BEGIN'#13#10#9#9'INSERT INTO @WHERETABLE VALUES ('#39'REPLACE(REPLACE(REPLA' +
      'CE(CompanyName,'#39#39' '#39#39','#39#39#39#39'),'#39#39','#39#39','#39#39#39#39'),'#39#39'.'#39#39','#39#39#39#39')  LIKE '#39#39'%'#39'+@C' +
      'OMPANYNAME+'#39'%'#39#39#39')'#13#10#9'END'#13#10#9'ELSE'#13#10#9'BEGIN '#13#10#9#9'INSERT INTO @WHERETAB' +
      'LE VALUES ('#39'CompanyName LIKE '#39#39'%'#39'+@COMPANYNAME+'#39'%'#39#39#39')'#13#10#9'END'#13#10'END' +
      #13#10#13#10'IF LEN(@CONTACT) > 0'#13#10'BEGIN'#13#10#9'IF @SPACES = 1'#13#10#9'BEGIN'#13#10#9#9'INSE' +
      'RT INTO @WHERETABLE VALUES ('#39'REPLACE(REPLACE(REPLACE(Contact,'#39#39' ' +
      #39#39','#39#39#39#39'),'#39#39','#39#39','#39#39#39#39'),'#39#39'.'#39#39','#39#39#39#39')  LIKE '#39#39'%'#39'+@CONTACT+'#39'%'#39#39#39')'#13#10#9'EN' +
      'D'#13#10#9'ELSE'#13#10#9'BEGIN'#13#10#9#9'INSERT INTO @WHERETABLE VALUES ('#39'Contact LIK' +
      'E '#39#39'%'#39'+@CONTACT+'#39'%'#39#39#39')'#13#10#9'END'#13#10'END'#13#10#13#10'--IF LEN(@STRNUMBER) > 0'#13#10'-' +
      '-BEGIN'#13#10'--'#9'IF @SPACES = 1'#13#10'--'#9'BEGIN'#13#10'--'#9#9'INSERT INTO @WHERETABLE' +
      ' VALUES ('#39'REPLACE(REPLACE(REPLACE(Street_Number,'#39#39' '#39#39','#39#39#39#39'),'#39#39','#39 +
      #39','#39#39#39#39'),'#39#39'.'#39#39','#39#39#39#39')  LIKE '#39#39'%'#39'+@STRNUMBER+'#39'%'#39#39#39')'#13#10'--'#9'END'#13#10'--'#9'ELS' +
      'E'#13#10'--'#9'BEGIN'#13#10'--'#9#9'INSERT INTO @WHERETABLE VALUES ('#39'Street_Number ' +
      'LIKE '#39#39#39'+@STRNUMBER+'#39#39#39#39')'#13#10'--'#9'END'#13#10'--END'#13#10#13#10'--IF LEN(@ADDRESS) >' +
      ' 0'#13#10'--BEGIN'#13#10'--'#9'IF @SPACES = 1'#13#10'--'#9'BEGIN'#13#10'--'#9#9'INSERT INTO @WHERE' +
      'TABLE VALUES ('#39'REPLACE(REPLACE(REPLACE(Street_Name,'#39#39' '#39#39','#39#39#39#39'),'#39 +
      #39','#39#39','#39#39#39#39'),'#39#39'.'#39#39','#39#39#39#39')  LIKE '#39#39'%'#39'+@ADDRESS+'#39'%'#39#39#39')'#13#10'--'#9'END'#13#10'--'#9'EL' +
      'SE'#13#10'--'#9'BEGIN'#13#10'--'#9#9'INSERT INTO @WHERETABLE VALUES ('#39'ISNULL(RTRIM(' +
      'LTRIM(Street_Name)),'#39#39#39#39')+ISNULL(RTRIM(LTRIM(Address2)),'#39#39#39#39') LI' +
      'KE '#39#39#39'+@ADDRESS+'#39'%'#39#39#39')'#13#10'--'#9'END'#13#10'--END'#13#10#13#10'--IF LEN(@CITY) > 0'#13#10'--' +
      'BEGIN'#13#10'--'#9'IF @SPACES = 1'#13#10'--'#9'BEGIN'#13#10'--'#9#9'INSERT INTO @WHERETABLE ' +
      'VALUES ('#39'REPLACE(REPLACE(REPLACE(City,'#39#39' '#39#39','#39#39#39#39'),'#39#39','#39#39','#39#39#39#39'),'#39#39 +
      '.'#39#39','#39#39#39#39')  LIKE '#39#39'%'#39'+@CITY+'#39'%'#39#39#39')'#13#10'--'#9'END'#13#10'--'#9'ELSE'#13#10'--'#9'BEGIN'#13#10'--' +
      #9#9'INSERT INTO @WHERETABLE VALUES ('#39'City LIKE '#39#39#39'+@CITY+'#39#39#39#39')'#13#10'--' +
      #9'END'#13#10'--END'#13#10#13#10'SELECT @WHERELIST = '#39#39#13#10'SELECT @WHERELIST = CASE ' +
      '@WHERELIST'#13#10#9'WHEN '#39#39' THEN ISNULL(WhereRecord, '#39#39')'#13#10#9'ELSE @WHEREL' +
      'IST + '#39' AND '#39' + ISNULL(WhereRecord, '#39#39')'#13#10#9'END'#13#10'FROM @WHERETABLE'#13 +
      #10#13#10'IF LEN(@WHERELIST) > 0'#13#10'BEGIN'#13#10#9'SET @SQL = @SQL +CHAR(13)+ '#39' ' +
      'WHERE '#39' + @WHERELIST ;'#13#10'END'#13#10#13#10'EXEC (@SQL)'
    Parameters = <
      item
        Name = 'Spaces'
        DataType = ftBoolean
        Size = -1
        Value = False
      end
      item
        Name = 'CompanyName'
        DataType = ftString
        Size = 3
        Value = 'ann'
      end
      item
        Name = 'Contact'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 224
    Top = 264
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 224
    Top = 320
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 336
    Top = 289
  end
end
