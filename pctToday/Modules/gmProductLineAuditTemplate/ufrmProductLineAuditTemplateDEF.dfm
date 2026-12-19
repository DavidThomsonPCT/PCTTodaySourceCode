object frmProductLineAuditTemplateDEF: TfrmProductLineAuditTemplateDEF
  Left = 0
  Top = 0
  Caption = 'Product Line Audit Template'
  ClientHeight = 347
  ClientWidth = 477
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 477
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 473
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 144
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProductLineAuditTemplate.ButtonImageList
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
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Hint = 'Add new record'
        Caption = 'New'
        ImageIndex = 7
        OnClick = btnNewClick
      end
    end
  end
  object pnlProductLineAuditTemplate: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 477
    Height = 306
    Align = alClient
    Buttons = []
    Caption = 'Product Line Audit Template'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 473
    ExplicitHeight = 305
    object Label5: TLabel
      Left = 24
      Top = 27
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Line'
    end
    object Label1: TLabel
      Left = 55
      Top = 54
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Stage'
    end
    object Label4: TLabel
      Left = 256
      Top = 54
      Width = 51
      Height = 13
      Caption = 'Sort Order'
    end
    object Label2: TLabel
      Left = 30
      Top = 81
      Width = 53
      Height = 13
      Alignment = taRightJustify
      Caption = 'Description'
    end
    object Label3: TLabel
      Left = 25
      Top = 136
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Explaination'
    end
    object Label6: TLabel
      Left = 14
      Top = 270
      Width = 69
      Height = 13
      Alignment = taRightJustify
      Caption = 'Effective Date'
      WordWrap = True
    end
    object Label7: TLabel
      Left = 230
      Top = 270
      Width = 58
      Height = 13
      Caption = 'Closed Date'
    end
    object Label8: TLabel
      Left = 16
      Top = 107
      Width = 67
      Height = 13
      Alignment = taRightJustify
      Caption = 'Audit Doc Link'
    end
    object edtStage: TcxDBComboBox
      Left = 89
      Top = 51
      DataBinding.DataField = 'Stage'
      DataBinding.DataSource = dsTemplate
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Bid'
        'Sold'
        'Finalized')
      TabOrder = 1
      Width = 145
    end
    object edtSortOrder: TcxDBCurrencyEdit
      Left = 313
      Top = 51
      DataBinding.DataField = 'SortOrder'
      DataBinding.DataSource = dsTemplate
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 2
      Width = 76
    end
    object edtDescription: TcxDBTextEdit
      Left = 89
      Top = 78
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsTemplate
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 300
    end
    object edtExplaination: TcxDBMemo
      Left = 89
      Top = 132
      DataBinding.DataField = 'Explaination'
      DataBinding.DataSource = dsTemplate
      TabOrder = 6
      Height = 129
      Width = 300
    end
    object edtEffectiveDate: TcxDBDateEdit
      Left = 89
      Top = 267
      DataBinding.DataField = 'EffectiveDate'
      DataBinding.DataSource = dsTemplate
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      TabOrder = 7
      Width = 95
    end
    object edtClosedDate: TcxDBDateEdit
      Left = 294
      Top = 267
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsTemplate
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      TabOrder = 8
      Width = 95
    end
    object edtLinkToDoc: TcxDBHyperLinkEdit
      Left = 89
      Top = 105
      DataBinding.DataField = 'LinkToDoc'
      DataBinding.DataSource = dsTemplate
      Properties.Alignment.Horz = taCenter
      Properties.UsePrefix = upNever
      TabOrder = 4
      Width = 300
    end
    object btnAuditDoc: TButton
      Left = 391
      Top = 105
      Width = 43
      Height = 22
      Hint = 'Get File'
      ImageAlignment = iaCenter
      ImageIndex = 0
      Images = cxImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = btnAuditDocClick
    end
    object cbProductLine: TcxDBLookupComboBox
      Left = 89
      Top = 24
      DataBinding.DataField = 'ProductLine'
      DataBinding.DataSource = dsTemplate
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ProductLine'
      Properties.ListColumns = <
        item
          FieldName = 'ProductLine'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProductLine
      TabOrder = 0
      Width = 145
    end
  end
  object alDB: TActionList
    Images = dmProductLineAuditTemplate.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 288
    Top = 112
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 9
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 8
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datTemplate: TADODataSet
    Connection = dmProductLineAuditTemplate.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * '#13#10'FROM ProductLineAuditTemplate'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 184
    Top = 168
  end
  object dsTemplate: TDataSource
    DataSet = datTemplate
    Left = 256
    Top = 168
  end
  object cxImageList1: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 12648856
    ImageInfo = <
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000002B744558745469746C65004F70656E3B466F6C6465723B426172733B
          526962626F6E3B5374616E646172643B4C6F6164F1C3C4630000022249444154
          785EA593BD6B545110C57F6FF3242AA9B412144B3FB1500CA20663FC032C6C44
          B0B010041194147616366295805A88A058898D8D106C444D6C44123426120959
          36B8316FD9F8F2B15F6FDFBD7746B9EFAD82019B1CB81C6698397366E006AACA
          461000859CC959F327FC079DC1E1C4C381D785807EB21815A827E642DF8DB1E7
          E30F4E8BA2A0CA1F12A5F7FA281D8488F61FBAFC940C8A6DD5987A76F3DE9D4B
          FB468F5C7D53653D0470B94B426704DC2AA4DF517184380E9EBBB6DD99E1F2A9
          03DB4072BB0AA2608C1B1BB8F5E10C6032012BA00E5C422016D4D2250D0E5F1C
          24E8DE0104A00208AA8ED1BB57FA80AEBF02A9CB046C82DA26625BE00CD4CBA8
          CF1B54F21A1556AB75809E20080A800BDEDD3EA67D8343C8CA272AD3E3C40B15
          54404510C92EA7A28888E7A5F92AEAD38A38AD862675B4E28864A1C872D460FF
          F961BC786E1B71A85A108B3A8B8A0149894BDF78FB6868DEAFB05A2E11CFCCD2
          B3AB174D221AB32F51DF90DD47457C8C737E1D114769B2CCCA9A19094DDBB154
          9A632D5A66E7F1BDB42BD3D85ADC29CC9A54C04F17C40B0951B1C29772FD4598
          B62D4B73737477F7B0796B487D6602DB58F6D63B2E347391E71CB59536F1CFC6
          D7FBEFA362D86AA4B018B1E7C44992C529926AD14F50BF7BA749BD082A5EA8BA
          9010D7CD0860C24633FD88AB1D9D1C79C5647E5D72560001505401554421B55A
          FEFCA3F9184803600BB00928B01EC13FB10206489E9CDDED0036FC9D7F01FAB6
          A14B22EE620A0000000049454E44AE426082}
      end>
  end
  object OpenDialog1: TOpenDialog
    Filter = 'PDF Files|*.PDF|All Files|*.*'
    Left = 408
    Top = 257
  end
  object qryProductLine: TADODataSet
    Connection = dmProductLineAuditTemplate.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM ProductLine'
    Parameters = <>
    Left = 400
    Top = 41
  end
  object dsProductLine: TDataSource
    DataSet = qryProductLine
    Left = 400
    Top = 72
  end
end
