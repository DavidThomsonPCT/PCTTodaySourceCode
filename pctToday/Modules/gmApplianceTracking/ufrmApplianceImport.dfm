object frmApplianceImport: TfrmApplianceImport
  Left = 0
  Top = 0
  Caption = 'Import PO Items'
  ClientHeight = 747
  ClientWidth = 1160
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlCutPaste: TJvCaptionPanel
    Left = 0
    Top = 127
    Width = 1160
    Height = 620
    Align = alClient
    Buttons = []
    Caption = 'Copy & Paste to Import'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 1
      Top = 302
      Width = 1152
      Height = 3
      Cursor = crVSplit
      Align = alTop
      ExplicitTop = 313
      ExplicitWidth = 396
    end
    object grdImport: TcxGrid
      Left = 1
      Top = 305
      Width = 1152
      Height = 308
      Align = alClient
      TabOrder = 0
      object tvImport: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsImport
        DataController.KeyFieldNames = 'RecId'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skSum
            Column = tvImportiQty
          end
          item
            Format = '$,0.00'
            Kind = skSum
            Column = tvImportcPrice
          end
          item
            Format = '$,0.00'
            Kind = skSum
            Column = tvImportcFreight
          end
          item
            Format = '$,0.00'
            Kind = skSum
            Column = tvImportcInstall
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvImportRoom
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = styOdd
        Styles.Header = styHeader
        object tvImportRecId: TcxGridDBColumn
          DataBinding.FieldName = 'RecId'
          Visible = False
        end
        object tvImportRoom: TcxGridDBColumn
          DataBinding.FieldName = 'Room'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvImportBrand: TcxGridDBColumn
          DataBinding.FieldName = 'Brand'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvImportModelNumber: TcxGridDBColumn
          Caption = 'Model #'
          DataBinding.FieldName = 'ModelNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvImportDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 275
        end
        object tvImportPrice: TcxGridDBColumn
          DataBinding.FieldName = 'Price'
          Visible = False
          Width = 62
        end
        object tvImportcPrice: TcxGridDBColumn
          Caption = 'Price'
          DataBinding.FieldName = 'cPrice'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvImportQty: TcxGridDBColumn
          DataBinding.FieldName = 'Qty'
          Visible = False
        end
        object tvImportiQty: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'iQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvImportInstall: TcxGridDBColumn
          DataBinding.FieldName = 'Install'
          Visible = False
          Width = 62
        end
        object tvImportcInstall: TcxGridDBColumn
          Caption = 'Install'
          DataBinding.FieldName = 'cInstall'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvImportFreight: TcxGridDBColumn
          DataBinding.FieldName = 'Freight'
          Visible = False
          Width = 81
        end
        object tvImportcFreight: TcxGridDBColumn
          Caption = 'Freight'
          DataBinding.FieldName = 'cFreight'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvImportAvailableFromFactory: TcxGridDBColumn
          Caption = 'Available From Factory'
          DataBinding.FieldName = 'AvailableFromFactory'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvImportScheduledDelivery: TcxGridDBColumn
          Caption = 'Scheduled Delivery'
          DataBinding.FieldName = 'ScheduledDelivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvImportDeliveryDate: TcxGridDBColumn
          Caption = 'Shipped Date'
          DataBinding.FieldName = 'DeliveryDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvImport: TcxGridLevel
        GridView = tvImport
      end
    end
    object pnlMemo: TPanel
      Left = 1
      Top = 24
      Width = 1152
      Height = 278
      Align = alTop
      TabOrder = 1
      DesignSize = (
        1152
        278)
      object Memo1: TMemo
        Left = 9
        Top = 8
        Width = 1130
        Height = 217
        Anchors = [akLeft, akTop, akRight, akBottom]
        Lines.Strings = (
          
            'Room'#9'Brand'#9'Model #'#9'Description'#9#9#9'Qty'#9'Price'#9#9'Install'#9'Freight (Ins' +
            'talled)'#9
          
            'Kitchen'#9'SubZero'#9'IC-30R-RH'#9'30" Integrated, Column, All Refrigerat' +
            'or, Right Hinge'#9#9#9'1'#9'$7,759.00'#9#9'$400.00'#9'$46.58'#9
          
            'Kitchen'#9'SubZero'#9'IC-18FI-LH'#9'18" Integrated, Column, All Freezer, ' +
            'Left Hinge'#9#9#9'1'#9'$7,079.00'#9#9'$400.00'#9'$42.45'#9
          
            'Kitchen'#9'SubZero Acc'#9'7023628'#9'Dual Installation Kit (Handle/Handle' +
            '), IT/IC Series'#9#9#9'1'#9'$229.00'#9#9'$75.00'#9'$1.39'#9
          
            'Kitchen'#9'Wolf'#9'GR366'#9'36" GAS RANGE, 6 BURNER, NG'#9#9#9'1'#9'$6,859.00'#9#9'$3' +
            '50.00'#9'$41.18'#9
          
            'Kitchen'#9'Wolf Acc'#9'822192*'#9'Black Knob Set - GR30 (free option)'#9#9#9'1' +
            #9'$0.00'#9#9'$0.00'#9'$0.00'#9)
        TabOrder = 0
        OnChange = Memo1Change
      end
      object btnImport: TButton
        Left = 7
        Top = 240
        Width = 105
        Height = 25
        Caption = 'Import >>>'
        Enabled = False
        TabOrder = 1
        OnClick = btnImportClick
      end
    end
  end
  object pnlPOInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1160
    Height = 86
    Align = alTop
    Buttons = []
    Caption = 'PO Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label10: TLabel
      Left = 159
      Top = 27
      Width = 25
      Height = 13
      Caption = 'PO #'
    end
    object Label1: TLabel
      Left = 115
      Top = 54
      Width = 69
      Height = 13
      Caption = 'Vendor Ref. #'
    end
    object Label2: TLabel
      Left = 599
      Top = 27
      Width = 37
      Height = 13
      Caption = 'Amount'
    end
    object Label4: TLabel
      Left = 373
      Top = 27
      Width = 41
      Height = 13
      Caption = 'PO Type'
    end
    object Label3: TLabel
      Left = 355
      Top = 54
      Width = 59
      Height = 13
      Caption = 'Product Line'
    end
    object edtPONum: TcxDBTextEdit
      Left = 190
      Top = 24
      DataBinding.DataField = 'PO_Num'
      DataBinding.DataSource = dsPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 145
    end
    object edtOrderRef: TcxDBTextEdit
      Left = 190
      Top = 51
      DataBinding.DataField = 'OrderReference'
      DataBinding.DataSource = dsPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 145
    end
    object edtAmount: TcxDBCurrencyEdit
      Left = 642
      Top = 24
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 145
    end
    object edtInstallPO: TcxDBImageComboBox
      Left = 420
      Top = 24
      DataBinding.DataField = 'InstallPO'
      DataBinding.DataSource = dsPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Labor'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'Material'
          Value = False
        end>
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 115
    end
    object edtProductLine: TcxDBTextEdit
      Left = 420
      Top = 51
      DataBinding.DataField = 'ProductLine'
      DataBinding.DataSource = dsPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 115
    end
  end
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 1160
    Height = 41
    Align = alTop
    TabOrder = 2
    DesignSize = (
      1160
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 152
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmApplianceTracking.imgList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 41
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 14
        Style = tbsSeparator
      end
    end
    object btnJobFolderLink: TButton
      Left = 1028
      Top = 7
      Width = 97
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Job Folder Link'
      TabOrder = 1
      OnClick = btnJobFolderLinkClick
    end
  end
  object mImport: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 696
    Top = 96
    object mImportRoom: TStringField
      FieldName = 'Room'
      Size = 50
    end
    object mImportBrand: TStringField
      FieldName = 'Brand'
      Size = 50
    end
    object mImportModelNumber: TStringField
      FieldName = 'ModelNumber'
      Size = 50
    end
    object mImportDescription: TStringField
      FieldName = 'Description'
      Size = 100
    end
    object mImportQty: TStringField
      DisplayWidth = 20
      FieldName = 'Qty'
    end
    object mImportPrice: TStringField
      FieldName = 'Price'
      Size = 50
    end
    object mImportInstall: TStringField
      FieldName = 'Install'
      Size = 50
    end
    object mImportFreight: TStringField
      FieldName = 'Freight'
      Size = 50
    end
    object mImportiQty: TIntegerField
      FieldName = 'iQty'
    end
    object mImportcPrice: TCurrencyField
      FieldName = 'cPrice'
    end
    object mImportcInstall: TCurrencyField
      FieldName = 'cInstall'
    end
    object mImportcFreight: TCurrencyField
      FieldName = 'cFreight'
    end
    object mImportScheduledDelivery: TDateTimeField
      FieldName = 'ScheduledDelivery'
    end
    object mImportAvailableFromFactory: TDateTimeField
      FieldName = 'AvailableFromFactory'
    end
    object mImportDeliveryDate: TDateTimeField
      FieldName = 'DeliveryDate'
    end
  end
  object dsImport: TDataSource
    DataSet = mImport
    Left = 744
    Top = 96
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 368
    Top = 458
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styHeader: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object dsPO: TDataSource
    DataSet = qryPO
    Left = 744
    Top = 40
  end
  object alDB: TActionList
    Images = dmApplianceTracking.imgList
    OnUpdate = alDBUpdate
    Left = 336
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 12
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 13
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object qryPO: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' PO.PO_Num'
      #9',PO.Date_Issued'
      #9',PO.Issued_By'
      #9',PO.JobID'
      #9',PO.Department'
      #9',PO.Vendor'
      #9',PO.VendorID'
      #9',PO.Description'
      #9',PO.ProductLine'
      #9',PO.Amount'
      #9',PO.OrderReference'
      #9',PO.ShippedDate'
      #9',PO.CostDate'
      #9',PO.CostBy'
      #9',PO.InstallPO'
      #9',PO.ApprovedDate'
      #9',PO.ApprovedBy'
      #9',PO.CancelledDate'
      #9',PO.CancelledBy'
      #9',PO.JobFolderLink'
      'FROM _vMTO_PurchaseOrders PO'
      'WHERE PO.PO_Num = :PONum')
    Left = 704
    Top = 40
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datPOItems: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    SQL.Strings = (
      'SELECT'
      #9' PO_Num'
      #9',VendorID'
      #9',ModelNumber'
      #9',POPrice'
      #9',OrderQuantity'
      #9',OrderDate'
      #9',OrderBy'
      #9',InstallPrice'
      #9',FreightPrice'
      #9',Brand'
      #9',Room'
      #9',LoginDate'
      #9',LoginBy'
      #9',PartDescription'
      #9',AvailableFromFactory'
      #9',ScheduledDelivery'
      #9',DeliveryDate'
      'FROM _MTO_PurchaseOrders_Items'
      'WHERE PO_Num = :PONum')
    Left = 472
    Top = 455
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
