object frmCompetitorSearch: TfrmCompetitorSearch
  Left = 0
  Top = 0
  Caption = 'Find Competitor'
  ClientHeight = 589
  ClientWidth = 813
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
    Top = 41
    Width = 813
    Height = 71
    Align = alTop
    Buttons = []
    Caption = 'Find Competitor'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label2: TLabel
      Left = 185
      Top = 22
      Width = 75
      Height = 13
      Alignment = taRightJustify
      Caption = 'Company Name'
    end
    object Label3: TLabel
      Left = 28
      Top = 22
      Width = 80
      Height = 13
      Alignment = taRightJustify
      Caption = 'Competitor Type'
    end
    object Label5: TLabel
      Left = 360
      Top = 22
      Width = 40
      Height = 13
      Caption = 'Location'
    end
    object Label7: TLabel
      Left = 478
      Top = 22
      Width = 69
      Height = 13
      Alignment = taRightJustify
      Caption = 'Owner'#39's Name'
    end
    object edtCompanyName: TcxTextEdit
      Left = 135
      Top = 38
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtCompanyNamePropertiesChange
      TabOrder = 1
      TextHint = 'Enter Business Name'
      OnExit = edtCompanyNameExit
      Width = 174
    end
    object edtOwnerName: TcxTextEdit
      Left = 453
      Top = 38
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtOwnerPropertiesChange
      TabOrder = 3
      TextHint = 'Enter Owner'#39's Name'
      OnExit = edtOwnerNameExit
      OnKeyDown = edtLicenseNumberKeyDown
      Width = 121
    end
    object edtLocation: TcxLookupComboBox
      Left = 315
      Top = 38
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
      Properties.OnChange = edtLocationPropertiesChange
      Properties.OnCloseUp = edtLocationExit
      TabOrder = 2
      OnExit = edtLocationExit
      Width = 132
    end
    object cbProductLine: TcxLookupComboBox
      Left = 6
      Top = 38
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ProductLine'
      Properties.ListColumns = <
        item
          FieldName = 'ProductLine'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProductLine
      Properties.OnCloseUp = cbProductLinePropertiesCloseUp
      TabOrder = 0
      Width = 127
    end
    object btnClearSearch: TButton
      Left = 604
      Top = 35
      Width = 75
      Height = 25
      Caption = 'Clear Search'
      TabOrder = 4
      OnClick = btnClearSearchClick
    end
  end
  object pnlContractors: TJvCaptionPanel
    Left = 0
    Top = 112
    Width = 813
    Height = 477
    Align = alClient
    Buttons = []
    Caption = 'Competitor Results'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdCompetitors: TcxGrid
      Left = 1
      Top = 24
      Width = 805
      Height = 446
      Align = alClient
      TabOrder = 0
      object tvCompetitors: TcxGridDBTableView
        OnDblClick = tvCompetitorsDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvCompetitorsEditing
        DataController.DataSource = dsCompetitors
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        DataController.OnCompare = tvContractorsDataControllerCompare
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCompetitors.styOddRow
        OnCustomDrawColumnHeader = tvCompetitorsCustomDrawColumnHeader
        object tvCompetitorsID: TcxGridDBColumn
          Caption = 'Cpmpetitor ID'
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvCompetitorsProductLine: TcxGridDBColumn
          Caption = 'Competitor Type'
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Nullstring = 'a'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Styles.OnGetContentStyle = tvCompetitorsProductLineStylesGetContentStyle
          Width = 125
        end
        object tvCompetitorsCompanyName: TcxGridDBColumn
          Caption = 'Company Name'
          DataBinding.FieldName = 'CompanyName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvCompetitorsCity: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'City'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 138
        end
        object tvCompetitorsMainAddress: TcxGridDBColumn
          Caption = 'Address'
          DataBinding.FieldName = 'MainAddress'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvCompetitorsOwnerName: TcxGridDBColumn
          Caption = 'Owner Name'
          DataBinding.FieldName = 'OwnerName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvCompetitorsState: TcxGridDBColumn
          Caption = 'St.'
          DataBinding.FieldName = 'State'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 39
        end
        object tvCompetitorsZip: TcxGridDBColumn
          DataBinding.FieldName = 'Zip'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvCompetitorsWebSiteURL: TcxGridDBColumn
          Caption = 'Website Link'
          DataBinding.FieldName = 'WebSiteURL'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          HeaderAlignmentHorz = taCenter
          Width = 205
        end
      end
      object lvCompetitors: TcxGridLevel
        GridView = tvCompetitors
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 813
    Height = 41
    Align = alTop
    TabOrder = 2
    object btnAddNewCompetitor: TButton
      Left = 24
      Top = 8
      Width = 130
      Height = 25
      Caption = 'Add New Competitor'
      TabOrder = 0
      OnClick = btnAddNewCompetitorClick
    end
    object btnWebBrowser: TButton
      Left = 188
      Top = 8
      Width = 130
      Height = 25
      Hint = 'Go to CA State website'
      Caption = 'Launch Browser'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnWebBrowserClick
    end
  end
  object dsCompetitors: TDataSource
    DataSet = qryCompetitors
    Left = 232
    Top = 320
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 336
    Top = 289
  end
  object qryCities: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Cities'
    Parameters = <>
    Left = 144
    Top = 262
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 144
    Top = 318
  end
  object qryProductLine: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#39'Cabinets'#39' AS ProductLine'#13#10'UNION'#13#10'SELECT '#39'Appliance'#39#13#10'UNI' +
      'ON'#13#10'SELECT '#39'Solid Surface'#39#13#10'UNION'#13#10'SELECT '#39'Flooring'#39#13#10'UNION'#13#10'SEL' +
      'ECT '#39'Design Service'#39#13#10'UNION'#13#10'SELECT '#39'Window Covering'#39#13#10#13#10
    Parameters = <>
    Left = 64
    Top = 265
  end
  object dsProductLine: TDataSource
    DataSet = qryProductLine
    Left = 64
    Top = 313
  end
  object qryCSLB: TADODataSet
    Connection = dmCompetitors.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT Value'#13#10'FROM SystemValues'#13#10'WHERE Name = :Name'
    Parameters = <
      item
        Name = 'Name'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 250
        Value = Null
      end>
    Left = 344
    Top = 350
  end
  object qryCompetitors: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PRODUCTLINE VARCHAR(50) = :ProductLine'#13#10'DECLARE @NAME V' +
      'ARCHAR(50) = :Name'#13#10'DECLARE @LOCATION VARCHAR(50) = :Location'#13#10'D' +
      'ECLARE @OWNER VARCHAR(50)'#9'= :Owner'#13#10#13#10'DECLARE @SQL VARCHAR(MAX)'#13 +
      #10'DECLARE @WHERETABLE TABLE (WhereRecord VARCHAR(MAX))'#13#10'DECLARE @' +
      'WHERELIST VARCHAR(MAX)'#13#10#13#10'SET @PRODUCTLINE = dbo.fnNumericOnly(@' +
      'PRODUCTLINE)'#13#10#13#10'SET @SQL = '#13#10#9#9#39'SELECT '#39'+'#13#10#9#9#39#9'C.ID '#39'+'#13#10#9#9#39#9',C.P' +
      'roductLine '#39'+'#13#10#9#9#39#9',C.CompanyName '#39'+'#13#10#9#9#39#9',C.Street_Number '#39'+'#13#10#9 +
      #9#39#9',ISNULL(RTRIM(LTRIM(C.Address)),'#39#39#39#39') AS MainAddress '#39'+'#13#10#9#9#39#9 +
      ',CIT.City '#39'+'#13#10#9#9#39#9',C.State '#39'+'#13#10#9#9#39#9',C.Zip '#39'+'#13#10#9#9#39#9',C.OwnerName '#39 +
      '+'#13#10#9#9#39#9',C.WebSiteURL '#39'+'#13#10#9#9#39'FROM Competitors.dbo.Competitors C '#39 +
      ' +'#13#10#9#9#39#9'LEFT OUTER JOIN mpcs.dbo.Cities CIT ON CIT.ID = C.City '#39 +
      #13#10#13#10'IF LEN(@PRODUCTLINE) > 0'#13#10'BEGIN'#13#10#9'INSERT INTO @WHERETABLE VA' +
      'LUES ('#39'REPLACE(REPLACE(REPLACE(C.ProductLine,'#39#39' '#39#39','#39#39#39#39'),'#39#39','#39#39','#39 +
      #39#39#39'),'#39#39'.'#39#39','#39#39#39#39')  = '#39#39#39'+@PRODUCTLINE+'#39#39#39#39')'#13#10'END'#13#10#13#10'IF LEN(@NAME)' +
      ' > 0'#13#10'BEGIN'#13#10#9'INSERT INTO @WHERETABLE VALUES ('#39'REPLACE(REPLACE(R' +
      'EPLACE(C.CompanyName,'#39#39' '#39#39','#39#39#39#39'),'#39#39','#39#39','#39#39#39#39'),'#39#39'.'#39#39','#39#39#39#39')  LIKE '#39 +
      #39'%'#39'+@NAME+'#39'%'#39#39#39')'#13#10'END'#13#10#13#10'IF LEN(@OWNER) > 0'#13#10'BEGIN'#13#10#9'INSERT INTO' +
      ' @WHERETABLE VALUES ('#39'REPLACE(REPLACE(REPLACE(C.OwnerName,'#39#39' '#39#39',' +
      #39#39#39#39'),'#39#39','#39#39','#39#39#39#39'),'#39#39'.'#39#39','#39#39#39#39')  LIKE '#39#39'%'#39'+@OWNER+'#39'%'#39#39#39')'#13#10'END'#13#10#13#10'I' +
      'F LEN(@LOCATION) > 0'#13#10'BEGIN'#13#10#9'INSERT INTO @WHERETABLE VALUES ('#39'R' +
      'EPLACE(REPLACE(REPLACE(CIT.City,'#39#39' '#39#39','#39#39#39#39'),'#39#39','#39#39','#39#39#39#39'),'#39#39'.'#39#39','#39#39 +
      #39#39')  LIKE '#39#39'%'#39'+@LOCATION+'#39'%'#39#39#39')'#13#10'END'#13#10#13#10'SELECT @WHERELIST = '#39#39#13#10 +
      'SELECT @WHERELIST = CASE @WHERELIST'#13#10#9'WHEN '#39#39' THEN ISNULL(WhereR' +
      'ecord, '#39#39')'#13#10#9'ELSE @WHERELIST + '#39' AND '#39' + ISNULL(WhereRecord, '#39#39')' +
      #13#10#9'END'#13#10'FROM @WHERETABLE'#13#10#13#10'IF LEN(@WHERELIST) > 0'#13#10'BEGIN'#13#10#9'SET ' +
      '@SQL = @SQL +CHAR(13)+ '#39' WHERE '#39' + @WHERELIST ;'#13#10'END'#13#10#13#10'EXEC (@S' +
      'QL)'
    Parameters = <
      item
        Name = 'ProductLine'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Name'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Location'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Owner'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 232
    Top = 256
  end
end
