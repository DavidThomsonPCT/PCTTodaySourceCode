object frmVendorContactList: TfrmVendorContactList
  Left = 0
  Top = 0
  Caption = 'Vendor Contact List'
  ClientHeight = 503
  ClientWidth = 849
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
    Width = 849
    Height = 153
    Align = alTop
    Buttons = []
    Caption = 'Vendor Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 845
    DesignSize = (
      843
      147)
    object Label1: TLabel
      Left = 52
      Top = 28
      Width = 72
      Height = 15
      Alignment = taRightJustify
      Caption = 'Vendor Name'
      FocusControl = edtCompanyName
    end
    object Label2: TLabel
      Left = 94
      Top = 57
      Width = 30
      Height = 15
      Alignment = taRightJustify
      Caption = 'Street'
      FocusControl = edtStreetNumber
    end
    object Label4: TLabel
      Left = 50
      Top = 86
      Width = 74
      Height = 15
      Alignment = taRightJustify
      Caption = 'Suite P.O. Box'
      FocusControl = edtSuitePOBox
    end
    object Label5: TLabel
      Left = 103
      Top = 115
      Width = 21
      Height = 15
      Alignment = taRightJustify
      Caption = 'City'
      FocusControl = edtCity
    end
    object Label6: TLabel
      Left = 344
      Top = 115
      Width = 26
      Height = 15
      Alignment = taRightJustify
      Caption = 'State'
      FocusControl = edtState
    end
    object Label7: TLabel
      Left = 425
      Top = 115
      Width = 17
      Height = 15
      Alignment = taRightJustify
      Caption = 'Zip'
      FocusControl = edtZipCode
    end
    object edtCompanyName: TcxDBTextEdit
      Left = 130
      Top = 25
      DataBinding.DataField = 'CompanyName'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 385
    end
    object edtStreetNumber: TcxDBTextEdit
      Left = 130
      Top = 54
      DataBinding.DataField = 'StreetNumber'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 39
    end
    object edtStreetName: TcxDBTextEdit
      Left = 175
      Top = 54
      DataBinding.DataField = 'StreetName'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 338
    end
    object edtSuitePOBox: TcxDBTextEdit
      Left = 130
      Top = 83
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 191
    end
    object edtCity: TcxDBTextEdit
      Left = 130
      Top = 112
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 191
    end
    object edtState: TcxDBTextEdit
      Left = 376
      Top = 112
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 33
    end
    object edtZipCode: TcxDBTextEdit
      Left = 448
      Top = 112
      DataBinding.DataField = 'ZipCode'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 65
    end
    object btnNewContact: TButton
      Left = 706
      Top = 25
      Width = 115
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Add New Contact'
      TabOrder = 7
      OnClick = btnNewContactClick
      ExplicitLeft = 702
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 153
    Width = 849
    Height = 350
    Align = alClient
    Buttons = []
    Caption = 'Vendor Contacts'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 845
    ExplicitHeight = 349
    object grdContactList: TcxGrid
      Left = 1
      Top = 24
      Width = 841
      Height = 319
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 837
      ExplicitHeight = 318
      object tvContactList: TcxGridDBTableView
        OnDblClick = tvContactListDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvContactListEditing
        DataController.DataSource = dsContactList
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmVendor.styOddRow
        object tvContactListVendorID: TcxGridDBColumn
          Caption = 'Vendor ID'
          DataBinding.FieldName = 'VendorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvContactListID: TcxGridDBColumn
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
        object tvContactListName: TcxGridDBColumn
          DataBinding.FieldName = 'Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 146
        end
        object tvContactListFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvContactListLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvContactListTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvContactListPhone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvContactListPhone_ext: TcxGridDBColumn
          Caption = 'Ext.'
          DataBinding.FieldName = 'Phone_ext'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvContactListCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvContactListEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 199
        end
        object tvContactListBillingContact: TcxGridDBColumn
          Caption = 'Billing Contact'
          DataBinding.FieldName = 'BillingContact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvContactListCloseDate: TcxGridDBColumn
          Caption = 'Close Date'
          DataBinding.FieldName = 'CloseDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvContactListCloseBy: TcxGridDBColumn
          Caption = 'Close By'
          DataBinding.FieldName = 'CloseBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvContactListCloseMemo: TcxGridDBColumn
          Caption = 'Close Memo'
          DataBinding.FieldName = 'CloseMemo'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvContactListLinkID: TcxGridDBColumn
          DataBinding.FieldName = 'LinkID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvContactList: TcxGridLevel
        GridView = tvContactList
      end
    end
  end
  object qryVendorInfo: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Vendor'#13#10'WHERE VendorID = :VendorID'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 884
      end>
    Left = 648
    Top = 64
  end
  object dsVendorInfo: TDataSource
    DataSet = qryVendorInfo
    Left = 648
    Top = 120
  end
  object qryContactList: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM Leads_Contacts '#13#10'WHERE VendorID = :VendorID'#13#10'ORD' +
      'ER BY CloseDate'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 25
      end>
    Left = 360
    Top = 288
  end
  object dsContactList: TDataSource
    DataSet = qryContactList
    Left = 352
    Top = 344
  end
end
