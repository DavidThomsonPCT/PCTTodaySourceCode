object frmProductWorkOrderProcess: TfrmProductWorkOrderProcess
  Left = 0
  Top = 0
  Caption = 'Workorder Process'
  ClientHeight = 833
  ClientWidth = 750
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlWOProcess: TJvCaptionPanel
    Left = 0
    Top = 171
    Width = 750
    Height = 662
    Align = alClient
    Buttons = []
    Caption = 'Workorder Process'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object pnlPunchlist: TJvCaptionPanel
      Left = 1
      Top = 114
      Width = 742
      Height = 60
      Align = alTop
      Buttons = []
      Caption = 'Punchlist'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
    end
    object pnlMiscCharge: TJvCaptionPanel
      Left = 1
      Top = 234
      Width = 742
      Height = 180
      Align = alTop
      Buttons = []
      Caption = 'Misc. Charge'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object Label2: TLabel
        Left = 24
        Top = 67
        Width = 102
        Height = 13
        Alignment = taRightJustify
        Caption = 'Misc. Charge Amount'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 39
        Top = 94
        Width = 87
        Height = 13
        Alignment = taRightJustify
        Caption = 'Misc. Charge Sent'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 80
        Top = 120
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = 'Paid Date'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label10: TLabel
        Left = 60
        Top = 147
        Width = 66
        Height = 13
        Alignment = taRightJustify
        Caption = 'Ordered Date'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edtAmount: TcxDBCurrencyEdit
        Left = 132
        Top = 64
        DataBinding.DataField = 'Amount'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        TabOrder = 0
        Width = 121
      end
      object edtMiscChargeSent: TcxDBDateEdit
        Left = 132
        Top = 91
        DataBinding.DataField = 'MiscChargeSent'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        Width = 121
      end
      object edtPaidDate: TcxDBDateEdit
        Left = 132
        Top = 118
        DataBinding.DataField = 'PaidDate'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Width = 121
      end
      object edtOrderedDate: TcxDBDateEdit
        Left = 132
        Top = 145
        DataBinding.DataField = 'OrderedDate'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 121
      end
    end
    object pnlWarranty: TJvCaptionPanel
      Left = 1
      Top = 174
      Width = 742
      Height = 60
      Align = alTop
      Buttons = []
      Caption = 'Warranty'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
    end
    object pnlPreScheduled: TJvCaptionPanel
      Left = 1
      Top = 54
      Width = 742
      Height = 60
      Align = alTop
      Buttons = []
      Caption = 'Pre-Scheduled'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 3
    end
    object pnlPO: TJvCaptionPanel
      Left = 1
      Top = 414
      Width = 742
      Height = 241
      Align = alClient
      Buttons = []
      Caption = 'Purchase Orders'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 4
      ExplicitTop = 416
      ExplicitHeight = 239
      object grdPOs: TcxGrid
        Left = 1
        Top = 24
        Width = 734
        Height = 210
        Align = alClient
        TabOrder = 0
        ExplicitHeight = 208
        object tvPOs: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsWOPOs
          DataController.DetailKeyFieldNames = 'PO_Num'
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          object tvPOsPO_Num: TcxGridDBColumn
            Caption = 'PO ID'
            DataBinding.FieldName = 'PO_Num'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPOsPONumMain: TcxGridDBColumn
            Caption = 'PO#'
            DataBinding.FieldName = 'PONumMain'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPOsSplitNumber: TcxGridDBColumn
            Caption = 'Part'
            DataBinding.FieldName = 'SplitNumber'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object tvPOsSplitCount: TcxGridDBColumn
            Caption = 'Part'
            DataBinding.FieldName = 'SplitCount'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPOsPOType: TcxGridDBColumn
            DataBinding.FieldName = 'POType'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
          end
          object tvPOsVendor: TcxGridDBColumn
            DataBinding.FieldName = 'Vendor'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvPOsAmount: TcxGridDBColumn
            Caption = 'PO Amount'
            DataBinding.FieldName = 'Amount'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 72
          end
          object tvPOsDescription: TcxGridDBColumn
            DataBinding.FieldName = 'Description'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 250
          end
        end
        object lvPOs: TcxGridLevel
          GridView = tvPOs
        end
      end
    end
    object pnlComplete: TPanel
      Left = 1
      Top = 24
      Width = 742
      Height = 30
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 5
      object Label104: TLabel
        Left = 41
        Top = 7
        Width = 85
        Height = 13
        Hint = 'OrderComplete_Date'
        Alignment = taRightJustify
        Caption = 'Process Complete'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label1: TLabel
        Left = 281
        Top = 7
        Width = 12
        Height = 13
        Hint = 'OrderComplete_By'
        Alignment = taRightJustify
        Caption = 'By'
      end
      object cbProcessed: TCheckBox
        Left = 132
        Top = 5
        Width = 17
        Height = 17
        TabOrder = 0
        OnClick = cbProcessedClick
      end
      object edtProcessedDate: TcxDBDateEdit
        Tag = 1
        Left = 172
        Top = 4
        DataBinding.DataField = 'ProcessedDate'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 95
      end
      object edtProcessedBy: TcxDBTextEdit
        Left = 299
        Top = 4
        DataBinding.DataField = 'ProcessedBy'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 100
      end
      object btnPO: TButton
        Left = 515
        Top = 1
        Width = 186
        Height = 25
        Caption = 'Add / Assign Purchase Orders'
        TabOrder = 3
        OnClick = btnPOClick
      end
    end
  end
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 750
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 98
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmProductLines.imgLstNavButtons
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
    object pnlProductLine: TPanel
      Left = 564
      Top = 1
      Width = 185
      Height = 39
      Align = alRight
      Caption = 'Window Covering'
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 750
    Height = 130
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label8: TLabel
      Left = 50
      Top = 24
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object Label17: TLabel
      Left = 184
      Top = 24
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object Label11: TLabel
      Left = 31
      Top = 48
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sales Rep'
      WordWrap = True
    end
    object Label18: TLabel
      Left = 214
      Top = 48
      Width = 62
      Height = 13
      Caption = 'Product  Rep'
    end
    object Label5: TLabel
      Left = 31
      Top = 72
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label6: TLabel
      Left = 19
      Top = 99
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Location'
    end
    object Label7: TLabel
      Left = 441
      Top = 24
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Stage'
    end
    object Label19: TLabel
      Left = 432
      Top = 48
      Width = 37
      Height = 13
      Alignment = taRightJustify
      Caption = 'Amount'
    end
    object Label21: TLabel
      Left = 604
      Top = 48
      Width = 23
      Height = 13
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object Label3: TLabel
      Left = 417
      Top = 75
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label15: TLabel
      Left = 437
      Top = 99
      Width = 32
      Height = 13
      Alignment = taRightJustify
      Caption = 'Owner'
    end
    object edtJobNum: TcxDBTextEdit
      Left = 84
      Top = 21
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 78
    end
    object edtPart: TcxDBTextEdit
      Left = 210
      Top = 21
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 47
    end
    object edtSalesInitials: TcxDBTextEdit
      Left = 84
      Top = 45
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 45
    end
    object edtPDSSalesRep: TcxDBTextEdit
      Left = 282
      Top = 45
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 45
    end
    object edtJobName: TcxDBTextEdit
      Left = 84
      Top = 69
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 250
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 85
      Top = 96
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 250
    end
    object edtStage: TcxDBTextEdit
      Left = 475
      Top = 21
      DataBinding.DataField = 'Stage'
      DataBinding.DataSource = dsProductInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 250
    end
    object edtStageAmount: TcxDBCurrencyEdit
      Left = 475
      Top = 45
      DataBinding.DataField = 'StageAmount'
      DataBinding.DataSource = dsProductInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 110
    end
    object edtStageDate: TcxDBDateEdit
      Left = 632
      Top = 45
      DataBinding.DataField = 'StageDate'
      DataBinding.DataSource = dsProductInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 93
    end
    object edtContractor: TcxDBTextEdit
      Left = 475
      Top = 72
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 250
    end
    object edtOwner: TcxDBTextEdit
      Left = 475
      Top = 96
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 250
    end
  end
  object datWorkOrder: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    OnCalcFields = datWorkOrderCalcFields
    CommandText = 'SELECT *'#13#10'FROM ProductWorkOrders'#13#10'WHERE ID = :WOID'
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 6
      end>
    Left = 200
    Top = 112
    object datWorkOrderID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object datWorkOrderJobID: TIntegerField
      FieldName = 'JobID'
    end
    object datWorkOrderProductID: TIntegerField
      FieldName = 'ProductID'
    end
    object datWorkOrderProductLineID: TIntegerField
      FieldName = 'ProductLineID'
    end
    object datWorkOrderTypeID: TIntegerField
      FieldName = 'TypeID'
    end
    object datWorkOrderAssignedToID: TIntegerField
      FieldName = 'AssignedToID'
    end
    object datWorkOrderDescription: TMemoField
      FieldName = 'Description'
      BlobType = ftMemo
    end
    object datWorkOrderComments: TMemoField
      FieldName = 'Comments'
      BlobType = ftMemo
    end
    object datWorkOrderBillable: TStringField
      FieldName = 'Billable'
      ReadOnly = True
      Size = 3
    end
    object datWorkOrderAmount: TBCDField
      FieldName = 'Amount'
      Precision = 19
    end
    object datWorkOrderLoginBy: TWideStringField
      FieldName = 'LoginBy'
      Size = 50
    end
    object datWorkOrderLoginDate: TDateTimeField
      FieldName = 'LoginDate'
    end
    object datWorkOrderProcessedBy: TWideStringField
      FieldName = 'ProcessedBy'
      Size = 50
    end
    object datWorkOrderProcessedDate: TDateTimeField
      FieldName = 'ProcessedDate'
    end
    object datWorkOrderReadyToScheduleBy: TWideStringField
      FieldName = 'ReadyToScheduleBy'
      Size = 50
    end
    object datWorkOrderReadyToScheduleDate: TDateTimeField
      FieldName = 'ReadyToScheduleDate'
    end
    object datWorkOrderStartBy: TWideStringField
      FieldName = 'StartBy'
      Size = 50
    end
    object datWorkOrderStartDate: TDateTimeField
      FieldName = 'StartDate'
    end
    object datWorkOrderCompleteBy: TWideStringField
      FieldName = 'CompleteBy'
      Size = 50
    end
    object datWorkOrderCompleteDate: TDateTimeField
      FieldName = 'CompleteDate'
    end
    object datWorkOrderClosedBy: TWideStringField
      FieldName = 'ClosedBy'
      Size = 50
    end
    object datWorkOrderClosedDate: TDateTimeField
      FieldName = 'ClosedDate'
    end
    object datWorkOrderStage: TStringField
      FieldName = 'Stage'
      ReadOnly = True
      Size = 21
    end
    object datWorkOrderStageDate: TDateTimeField
      FieldName = 'StageDate'
      ReadOnly = True
    end
    object datWorkOrderMiscChargeSent: TDateTimeField
      FieldName = 'MiscChargeSent'
    end
    object datWorkOrderPaidDate: TDateTimeField
      FieldName = 'PaidDate'
    end
    object datWorkOrderOrderedDate: TDateTimeField
      FieldName = 'OrderedDate'
    end
    object datWorkOrderCancelledBy: TWideStringField
      FieldName = 'CancelledBy'
      Size = 50
    end
    object datWorkOrderCancelledDate: TDateTimeField
      FieldName = 'CancelledDate'
    end
    object datWorkOrderCancelledReasonID: TIntegerField
      FieldName = 'CancelledReasonID'
    end
    object datWorkOrderCancelledReason: TMemoField
      FieldName = 'CancelledReason'
      BlobType = ftMemo
    end
    object datWorkOrderLaborCost: TBCDField
      FieldName = 'LaborCost'
      Precision = 19
    end
    object datWorkOrderMaterialCost: TBCDField
      FieldName = 'MaterialCost'
      Precision = 19
    end
    object datWorkOrderAdminCost: TBCDField
      FieldName = 'AdminCost'
      Precision = 19
    end
    object datWorkOrderTotalCost: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'TotalCost'
      Calculated = True
    end
  end
  object dsWorkOrder: TDataSource
    DataSet = datWorkOrder
    Left = 232
    Top = 112
  end
  object alDB: TActionList
    Images = dmProductLines.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 264
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 10
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 9
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.Par' +
      't) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum A' +
      'S VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',J' +
      'D.Job_Location'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Committed_Delivery_' +
      'Date'#13#10#9',JD.Shipped'#13#10#9',JD.JobFolderLink'#13#10#9',JD.Sales_Initial'#13#10#9',JD' +
      '.Owner'#13#10#9',JD.Buyer'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',CTL.S' +
      'uitePOBox'#13#10#9',CTL.State'#13#10#9',CTL.Zip'#13#10'FROM PCJobData JD'#13#10#9'LEFT OUTE' +
      'R JOIN Contractor C ON C.ID = JD.ContractorID'#13#10#9'INNER JOIN custo' +
      'mteamlog CTL ON CTL.jobnum = JD.ID'#13#10'WHERE JD.ID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 339
    Top = 79
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 403
    Top = 79
  end
  object qryWOPOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'#13#10#13#10'INSERT INTO @T' +
      'ABLE'#13#10'SELECT PO_Num, MAX(SplitNumbEr) FROM _MTO_PurchaseOrders W' +
      'HERE SplitNumber > 1 GROUP BY PO_Num'#13#10#13#10#13#10'SELECT '#13#10#9'PO.PO_Num'#13#10#9 +
      ',ISNULL(PO.PoNumMain, PO.PO_Num) As PONumMain'#13#10#9',SplitNumber'#13#10#9',' +
      'CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.SplitNu' +
      'mber AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) END ' +
      'AS SplitCount'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 THEN '#39'Labour'#39 +
      ' ELSE '#39'Material'#39' END AS POType'#13#10#9',V.CompanyName AS Vendor'#13#10#9',PO.' +
      'Amount'#13#10#9',PO.Description'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'LEFT OUT' +
      'ER JOIN @TABLE T ON T.PONum = PO.PO_Num'#13#10#9'LEFT OUTER JOIN Vendor' +
      ' V ON V.VendorID = PO.VendorID '#13#10'WHERE PO.WOID = :WOID'#13#10
    Parameters = <
      item
        Name = 'WOID'
        DataType = ftInteger
        Size = -1
        Value = 6
      end>
    Left = 539
    Top = 95
  end
  object dsWOPOs: TDataSource
    DataSet = qryWOPOs
    Left = 579
    Top = 95
  end
  object qryProductInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'#13#10'DECLARE @JOBID INT ' +
      '=  :JobID'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10'DECLARE @WHERE VARCHAR(50)' +
      #13#10'DECLARE @PRODUCT VARCHAR(50)'#13#10#13#10'SET @PRODUCT = '#13#10#9'CASE '#13#10#9#9'WHE' +
      'N @PRODUCTLINEID = 1 THEN '#39'PCJobData'#39#13#10#9#9'WHEN @PRODUCTLINEID = 2' +
      ' THEN '#39'Appliance'#39#13#10#9#9'WHEN @PRODUCTLINEID = 3 THEN '#39'CounterTop'#39#13#10 +
      #9#9'WHEN @PRODUCTLINEID = 4 THEN '#39'Floor'#39#13#10#9#9'WHEN @PRODUCTLINEID = ' +
      '5 THEN '#39'Tile'#39#13#10#9#9'WHEN @PRODUCTLINEID = 6 THEN '#39'Wood'#39#13#10#9#9'WHEN @PR' +
      'ODUCTLINEID = 7 THEN '#39'Carpet'#39#13#10#9#9'WHEN @PRODUCTLINEID = 8 THEN '#39'W' +
      'indow'#39#13#10#9#9'WHEN @PRODUCTLINEID = 9 THEN '#39'Design'#39#13#10#9'END'#13#10#13#10'IF @PRO' +
      'DUCTLINEID <> 1'#13#10'BEGIN'#13#10#9'SET @SQL = '#13#10#9#9#39'SELECT P.Description, P' +
      '.InstallInspected_Complete , S.<Product>Stage AS Stage'#13#10#9#9#9',S.<P' +
      'roduct>StageAmount AS StageAmount'#13#10#9#9#9',S.<Product>StageDate AS S' +
      'tageDate'#13#10#9#9' FROM <Product>_Jobs P'#13#10#9#9#9'INNER JOIN v<Product>Stag' +
      'e S ON S.ID = P.ID'#13#10#9#9' WHERE P.JobID = '#39' + CAST(@JOBID AS VARCHA' +
      'R(10))'#13#10#13#10#9'SET @SQL = REPLACE(@SQL,'#39'<Product>'#39', @PRODUCT)'#13#10'END'#13#10 +
      'ELSE'#13#10'BEGIN'#13#10#9'SET @SQL = '#13#10#9#9#39'SELECT P.Description, P.Closed_by_' +
      'CabInstall AS InstallInspected_Complete, S.CabinetJobStage AS St' +
      'age'#13#10#9#9#9',S.CabinetJobStageAmount AS StageAmount'#13#10#9#9#9',S.CabinetJo' +
      'bStageDate AS StageDate'#13#10#9#9' FROM PCJobData P'#13#10#9#9#9'INNER JOIN vCab' +
      'inetStage S ON S.ID = P.ID'#13#10#9#9' WHERE P.ID = '#39' + CAST(@JOBID AS V' +
      'ARCHAR(10))'#13#10'END'#13#10#13#10'EXEC (@SQL)'#13#10#13#10
    Parameters = <
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = 6
      end
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 405843
      end>
    Left = 120
    Top = 111
  end
  object dsProductInfo: TDataSource
    DataSet = qryProductInfo
    Left = 144
    Top = 111
  end
end
