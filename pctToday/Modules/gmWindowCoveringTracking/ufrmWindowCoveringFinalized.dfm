object frmWindowCoveringFinalized: TfrmWindowCoveringFinalized
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'WindowCovering Admin. Form'
  ClientHeight = 559
  ClientWidth = 431
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 431
    Height = 41
    Align = alTop
    TabOrder = 0
    object tbButtons: TToolBar
      Left = 1
      Top = 1
      Width = 104
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'tbButtons'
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
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 431
    Height = 518
    Align = alClient
    TabOrder = 1
    ExplicitHeight = 536
    object pnlFinalized: TPanel
      Left = 1
      Top = 1
      Width = 429
      Height = 219
      Align = alTop
      TabOrder = 0
      object Label41: TLabel
        Left = 1
        Top = 1
        Width = 168
        Height = 14
        Align = alTop
        Caption = ' Finalized Sales Information'
        Color = cl3DLight
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
      end
      object Label8: TLabel
        Left = 69
        Top = 27
        Width = 81
        Height = 13
        Alignment = taRightJustify
        Caption = 'Finalized Amount'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label1: TLabel
        Left = 73
        Top = 54
        Width = 77
        Height = 13
        Alignment = taRightJustify
        Caption = 'Product Amount'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 121
        Top = 135
        Width = 29
        Height = 13
        Alignment = taRightJustify
        Caption = 'Install'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 81
        Top = 189
        Width = 69
        Height = 13
        Alignment = taRightJustify
        Caption = 'Total Contract'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 104
        Top = 81
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = 'Sales Tax'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 116
        Top = 108
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = 'Freight'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label6: TLabel
        Left = 92
        Top = 162
        Width = 58
        Height = 13
        Alignment = taRightJustify
        Caption = 'Design Fees'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edtFinalizedAmount: TcxDBCurrencyEdit
        Left = 156
        Top = 24
        TabStop = False
        DataBinding.DataField = 'Finalized_Amount'
        DataBinding.DataSource = dsWindowCoveringJobs
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.TextStyle = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 100
      end
      object edtProductAmount: TcxDBCurrencyEdit
        Left = 156
        Top = 51
        DataBinding.DataField = 'ProductAmount'
        DataBinding.DataSource = dsWindowCoveringJobs
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 100
      end
      object edtInstallAmount: TcxDBCurrencyEdit
        Left = 156
        Top = 132
        DataBinding.DataField = 'InstallAmount'
        DataBinding.DataSource = dsWindowCoveringJobs
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 4
        Width = 100
      end
      object edtTotalContract: TcxDBCurrencyEdit
        Left = 156
        Top = 186
        DataBinding.DataField = 'CalcTotalContract'
        DataBinding.DataSource = dsWindowCoveringJobs
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 100
      end
      object edtDifference: TcxDBCurrencyEdit
        Left = 270
        Top = 105
        DataBinding.DataField = 'ContractDiff'
        DataBinding.DataSource = dsWindowCoveringJobs
        Enabled = False
        ParentFont = False
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 100
      end
      object edtSalesTaxAmount: TcxDBCurrencyEdit
        Left = 156
        Top = 78
        DataBinding.DataField = 'SalesTaxAmount'
        DataBinding.DataSource = dsWindowCoveringJobs
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 2
        Width = 100
      end
      object edtFreightAmount: TcxDBCurrencyEdit
        Left = 156
        Top = 105
        DataBinding.DataField = 'FreightAmount'
        DataBinding.DataSource = dsWindowCoveringJobs
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 3
        Width = 100
      end
      object edtDesignFees: TcxDBCurrencyEdit
        Left = 156
        Top = 159
        DataBinding.DataField = 'DesignFees'
        DataBinding.DataSource = dsWindowCoveringJobs
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 5
        Width = 100
      end
    end
    object pnlPOSummary: TPanel
      Left = 1
      Top = 220
      Width = 429
      Height = 155
      Align = alTop
      TabOrder = 1
      ExplicitTop = 241
      DesignSize = (
        429
        155)
      object grdPOSummary: TcxGrid
        Left = 4
        Top = 30
        Width = 423
        Height = 120
        Anchors = [akLeft, akTop, akRight, akBottom]
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object tvPOSummary: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsPOSummary
          DataController.KeyFieldNames = 'PO_Num'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '$,0.00;($,0.00)'
              Kind = skSum
              Column = tvPOSummaryAmount
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvPOSummaryPO_Num
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.CellAutoHeight = True
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          object tvPOSummaryPOType: TcxGridDBColumn
            Caption = 'PO Type'
            DataBinding.FieldName = 'POType'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 61
          end
          object tvPOSummaryPO_Num: TcxGridDBColumn
            Caption = 'PO #'
            DataBinding.FieldName = 'PO_Num'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
          end
          object tvPOSummaryAmount: TcxGridDBColumn
            DataBinding.FieldName = 'Amount'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
        end
        object lvPOSummary: TcxGridLevel
          GridView = tvPOSummary
        end
      end
      object Panel1: TPanel
        Left = 1
        Top = 1
        Width = 427
        Height = 22
        Align = alTop
        TabOrder = 1
        object Label13: TLabel
          Left = 1
          Top = 1
          Width = 160
          Height = 14
          Align = alClient
          Caption = ' PO Summary Information'
          Color = cl3DLight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object Button1: TButton
          Left = 351
          Top = 1
          Width = 75
          Height = 20
          Align = alRight
          Caption = 'View PO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = Button1Click
        end
      end
    end
    object pnlOrdered: TPanel
      Left = 1
      Top = 375
      Width = 429
      Height = 142
      Align = alClient
      TabOrder = 2
      ExplicitTop = 396
      ExplicitHeight = 139
      object Label14: TLabel
        Left = 1
        Top = 1
        Width = 135
        Height = 14
        Align = alTop
        Caption = ' Ordering Information'
        Color = cl3DLight
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
      end
      object Label9: TLabel
        Left = 68
        Top = 28
        Width = 69
        Height = 13
        Alignment = taRightJustify
        Caption = 'Vendor Ref. #'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label10: TLabel
        Left = 44
        Top = 54
        Width = 141
        Height = 13
        Alignment = taRightJustify
        Caption = 'Window Covering Order Date'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 20
        Top = 81
        Width = 165
        Height = 13
        Alignment = taRightJustify
        Caption = 'Window Covering Requested Date'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label12: TLabel
        Left = 29
        Top = 108
        Width = 156
        Height = 13
        Alignment = taRightJustify
        Caption = 'Window Covering Available Date'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edtOrderNumber: TcxDBTextEdit
        Left = 144
        Top = 24
        DataBinding.DataField = 'OrderRefs'
        DataBinding.DataSource = dsPOInfo
        Enabled = False
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 225
      end
      object edtOrderDate: TcxDBDateEdit
        Left = 192
        Top = 51
        DataBinding.DataField = 'Ordered_Date'
        DataBinding.DataSource = dsWindowCoveringJobs
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        Properties.DateButtons = [btnClear, btnToday]
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 100
      end
      object edtRequestDate: TcxDBDateEdit
        Left = 192
        Top = 78
        DataBinding.DataField = 'Order_Requested_Date'
        DataBinding.DataSource = dsWindowCoveringJobs
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        Properties.DateButtons = [btnClear, btnToday]
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 2
        Width = 100
      end
      object edtAvailableDate: TcxDBDateEdit
        Left = 192
        Top = 105
        DataBinding.DataField = 'Order_Available_Date'
        DataBinding.DataSource = dsWindowCoveringJobs
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        Properties.DateButtons = [btnClear, btnToday]
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 3
        Width = 100
      end
    end
  end
  object datWindowCoveringJobs: TADODataSet
    Connection = dmApplianceTracking.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT'#13#10#9'ID'#13#10#9',JobID'#13#10#9',Finalized_Amount'#13#10#9',SalesTaxAmount'#13#10#9',Fr' +
      'eightAmount'#13#10#9',ProductAmount'#13#10#9',InstallAmount'#13#10#9',DesignFees'#13#10#9',D' +
      'iscountAmount'#13#10#9',Order_Number'#13#10#9',Ordered_Date'#13#10#9',Order_Requested' +
      '_Date'#13#10#9',Order_Available_Date'#13#10'FROM Window_Jobs'#13#10'WHERE ID = :Win' +
      'dowID'
    Parameters = <
      item
        Name = 'WindowID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 280
    Top = 52
  end
  object dsWindowCoveringJobs: TDataSource
    DataSet = cdsWindowCoveringJobs
    Left = 328
    Top = 100
  end
  object dsPOSummary: TDataSource
    DataSet = qryPOSummary
    Left = 328
    Top = 156
  end
  object qryPOSummary: TADODataSet
    Connection = dmApplianceTracking.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'PO_Num'#13#10#9',CASE WHEN InstallPO =  1 THEN '#39'Install'#39' ELSE' +
      ' '#39'Product'#39' END AS POType'#13#10#9',SUM(Amount) AS Amount'#13#10'FROM _MTO_Pur' +
      'chaseOrders'#13#10'WHERE JobID = :JobID AND ProductLine = '#39'WindowCover' +
      'ing'#39#13#10'GROUP BY '#13#10#9'PO_Num'#13#10#9',CASE WHEN InstallPO =  1 THEN '#39'Insta' +
      'll'#39' ELSE '#39'Product'#39' END'#13#10'ORDER BY ISNULL(CASE WHEN InstallPO =  1' +
      ' THEN '#39'Install'#39' ELSE '#39'Product'#39' END,0) DESC'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '396554'
      end>
    Left = 280
    Top = 156
  end
  object alDB: TActionList
    Images = dmApplianceTracking.imgList
    OnUpdate = alDBUpdate
    Left = 256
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
  object cdsWindowCoveringJobs: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspWindowCoveringJobs'
    BeforePost = cdsWindowCoveringJobsBeforePost
    OnCalcFields = cdsWindowCoveringJobsCalcFields
    Left = 280
    Top = 100
    object cdsWindowCoveringJobsID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object cdsWindowCoveringJobsJobID: TIntegerField
      FieldName = 'JobID'
    end
    object cdsWindowCoveringJobsFinalized_Amount: TBCDField
      FieldName = 'Finalized_Amount'
      Precision = 18
      Size = 2
    end
    object cdsWindowCoveringJobsProductAmount: TBCDField
      FieldName = 'ProductAmount'
      Precision = 19
    end
    object cdsWindowCoveringJobsInstallAmount: TBCDField
      FieldName = 'InstallAmount'
      Precision = 19
    end
    object cdsWindowCoveringJobsDiscountAmount: TBCDField
      FieldName = 'DiscountAmount'
      Precision = 18
      Size = 2
    end
    object cdsWindowCoveringJobsCalcTotalContract: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'CalcTotalContract'
      ProviderFlags = []
      Calculated = True
    end
    object cdsWindowCoveringJobsContractLessDiscount: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'ContractLessDiscount'
      ProviderFlags = []
      Calculated = True
    end
    object cdsWindowCoveringJobsContractDiff: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'ContractDiff'
      ProviderFlags = []
      Calculated = True
    end
    object cdsWindowCoveringJobsOrder_Number: TWideStringField
      FieldName = 'Order_Number'
      Size = 50
    end
    object cdsWindowCoveringJobsOrdered_Date: TDateTimeField
      FieldName = 'Ordered_Date'
    end
    object cdsWindowCoveringJobsOrder_Requested_Date: TDateTimeField
      FieldName = 'Order_Requested_Date'
    end
    object cdsWindowCoveringJobsOrder_Available_Date: TDateTimeField
      FieldName = 'Order_Available_Date'
    end
    object cdsWindowCoveringJobsSalesTaxAmount: TBCDField
      FieldName = 'SalesTaxAmount'
      Precision = 19
    end
    object cdsWindowCoveringJobsFreightAmount: TBCDField
      FieldName = 'FreightAmount'
      Precision = 19
    end
    object cdsWindowCoveringJobsDesignFees: TBCDField
      FieldName = 'DesignFees'
      Precision = 19
    end
  end
  object dspWindowCoveringJobs: TDataSetProvider
    DataSet = datWindowCoveringJobs
    Left = 328
    Top = 52
  end
  object qryPOInfo: TADODataSet
    Connection = dmApplianceTracking.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'AJ.JobID'#13#10#9',SUBSTRING((SELECT ISNULL(CAST(PO.OrderRefe' +
      'rence AS VARCHAR(10)),'#39#39')+'#39','#39' '#13#10#9'  FROM _MTO_PurchaseOrders PO'#13#10 +
      #9'  WHERE PO.JobID = AJ.JobID AND PO.ProductLine = '#39'WindowCoverin' +
      'g'#39#13#10'  '#9'  GROUP BY ISNULL(CAST(PO.OrderReference AS VARCHAR(10)),' +
      #39#39') FOR XML PATH('#39#39')), 1, (LEN((SELECT ISNULL(CAST(PO.OrderRefer' +
      'ence AS VARCHAR(10)),'#39#39')+'#39','#39' '#13#10#9'  FROM _MTO_PurchaseOrders PO'#13#10#9 +
      '  WHERE PO.JobID = AJ.JobID AND PO.ProductLine = '#39'WindowCovering' +
      #39#13#10'  '#9'  GROUP BY ISNULL(CAST(PO.OrderReference AS VARCHAR(10)),'#39 +
      #39') FOR XML PATH('#39#39')))-1)) AS OrderRefs'#13#10'FROM dbo.Window_Jobs AS ' +
      'AJ'#13#10'WHERE AJ.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 399363
      end>
    Left = 289
    Top = 442
  end
  object dsPOInfo: TDataSource
    DataSet = qryPOInfo
    Left = 353
    Top = 450
  end
end
