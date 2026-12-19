object frmApplianceFinalized: TfrmApplianceFinalized
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Finalized Appliance Admin Form'
  ClientHeight = 581
  ClientWidth = 792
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
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 792
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 424
    object Label15: TLabel
      Left = 197
      Top = 13
      Width = 67
      Height = 13
      Alignment = taRightJustify
      Caption = 'Billing Contact'
    end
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
    object edtBillingContactID: TcxDBLookupComboBox
      Left = 270
      Top = 10
      DataBinding.DataField = 'BillingContactID'
      DataBinding.DataSource = dsApplianceJobs
      Properties.Alignment.Horz = taCenter
      Properties.DropDownWidth = 250
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end
        item
          FieldName = 'email'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBillingContact
      Properties.ReadOnly = False
      TabOrder = 1
      Width = 145
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 792
    Height = 540
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 424
    object pnlFinalized: TPanel
      Left = 1
      Top = 1
      Width = 790
      Height = 245
      Align = alTop
      TabOrder = 0
      ExplicitTop = -3
      object Label41: TLabel
        Left = 1
        Top = 1
        Width = 788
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
        ExplicitWidth = 168
      end
      object Label8: TLabel
        Left = 56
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
        Left = 60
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
      object Label2: TLabel
        Left = 91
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
        Left = 103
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
      object Label4: TLabel
        Left = 108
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
        Left = 68
        Top = 162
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
      object Label6: TLabel
        Left = 47
        Top = 189
        Width = 90
        Height = 13
        Alignment = taRightJustify
        Caption = 'Appliance Discount'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label7: TLabel
        Left = 27
        Top = 216
        Width = 110
        Height = 13
        Alignment = taRightJustify
        Caption = 'Contract Less Discount'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edtFinalizedAmount: TcxDBCurrencyEdit
        Left = 143
        Top = 24
        TabStop = False
        DataBinding.DataField = 'Finalized_Amount'
        DataBinding.DataSource = dsApplianceJobs
        Enabled = False
        ParentFont = False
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
        Left = 143
        Top = 51
        DataBinding.DataField = 'ProductAmount'
        DataBinding.DataSource = dsApplianceJobs
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 100
      end
      object edtSalesTaxAmount: TcxDBCurrencyEdit
        Left = 143
        Top = 78
        DataBinding.DataField = 'SalesTaxAmount'
        DataBinding.DataSource = dsApplianceJobs
        ParentFont = False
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
        Left = 143
        Top = 105
        DataBinding.DataField = 'FreightAmount'
        DataBinding.DataSource = dsApplianceJobs
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 3
        Width = 100
      end
      object edtInstallAmount: TcxDBCurrencyEdit
        Left = 143
        Top = 132
        DataBinding.DataField = 'InstallAmount'
        DataBinding.DataSource = dsApplianceJobs
        ParentFont = False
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
        Left = 143
        Top = 159
        DataBinding.DataField = 'CalcTotalContract'
        DataBinding.DataSource = dsApplianceJobs
        Enabled = False
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 100
      end
      object edtDifference: TcxDBCurrencyEdit
        Left = 269
        Top = 159
        DataBinding.DataField = 'ContractDiff'
        DataBinding.DataSource = dsApplianceJobs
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
        TabOrder = 6
        Width = 100
      end
      object edtDiscountAmount: TcxDBCurrencyEdit
        Left = 143
        Top = 186
        DataBinding.DataField = 'DiscountAmount'
        DataBinding.DataSource = dsApplianceJobs
        Enabled = False
        ParentFont = False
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
      object edtContractLessDiscount: TcxDBCurrencyEdit
        Left = 143
        Top = 213
        DataBinding.DataField = 'ContractLessDiscount'
        DataBinding.DataSource = dsApplianceJobs
        Enabled = False
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 100
      end
    end
    object pnlPOSummary: TPanel
      Left = 1
      Top = 246
      Width = 790
      Height = 155
      Align = alTop
      TabOrder = 1
      ExplicitWidth = 422
      DesignSize = (
        790
        155)
      object grdPOSummary: TcxGrid
        Left = 4
        Top = 30
        Width = 784
        Height = 120
        Anchors = [akLeft, akTop, akRight, akBottom]
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 416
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
        Width = 788
        Height = 22
        Align = alTop
        TabOrder = 1
        ExplicitWidth = 420
        object Label13: TLabel
          Left = 1
          Top = 1
          Width = 711
          Height = 20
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
          ExplicitWidth = 160
          ExplicitHeight = 14
        end
        object Button1: TButton
          Left = 712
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
          ExplicitLeft = 344
        end
      end
    end
    object pnlOrdered: TPanel
      Left = 1
      Top = 401
      Width = 790
      Height = 138
      Align = alClient
      TabOrder = 2
      ExplicitWidth = 422
      object Label14: TLabel
        Left = 1
        Top = 1
        Width = 788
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
        ExplicitWidth = 135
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
        Left = 34
        Top = 54
        Width = 103
        Height = 13
        Alignment = taRightJustify
        Caption = 'Appliance Order Date'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 10
        Top = 81
        Width = 127
        Height = 13
        Alignment = taRightJustify
        Caption = 'Appliance Requested Date'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label12: TLabel
        Left = 19
        Top = 108
        Width = 118
        Height = 13
        Alignment = taRightJustify
        Caption = 'Appliance Available Date'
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
        Left = 144
        Top = 51
        DataBinding.DataField = 'Ordered_Date'
        DataBinding.DataSource = dsApplianceJobs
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
        Left = 144
        Top = 78
        DataBinding.DataField = 'Order_Requested_Date'
        DataBinding.DataSource = dsApplianceJobs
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
        Left = 144
        Top = 105
        DataBinding.DataField = 'Order_Available_Date'
        DataBinding.DataSource = dsApplianceJobs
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
  object dsApplianceJobs: TDataSource
    DataSet = datApplianceJobs
    Left = 296
    Top = 74
  end
  object dsPOSummary: TDataSource
    DataSet = qryPOSummary
    Left = 296
    Top = 132
  end
  object alDB: TActionList
    Images = dmApplianceTracking.imgList
    OnUpdate = alDBUpdate
    Left = 312
    Top = 232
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
  object dsPOInfo: TDataSource
    DataSet = qryPOInfo
    Left = 361
    Top = 506
  end
  object dsBillingContact: TDataSource
    DataSet = qryBillingContact
    Left = 41
    Top = 98
  end
  object qryBillingContact: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      ''
      
        ';WITH JobContacts (JobID,ID,First_Name,Last_Name,Phone,Cell,Emai' +
        'l,Name,Title,RoleType,Sort,BillingContact) AS'
      #9'(SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Buyer'#39' AS RoleType'
      #9#9',2 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Buyer'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Contractor'#39' AS RoleType'
      #9#9',1 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      
        #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Contracto' +
        'r'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'CustomerService'#39' AS RoleType'
      #9#9',7 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      
        #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_CustomerS' +
        'ervice'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Designer'#39' AS RoleType'
      #9#9',5 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Designer'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'JobSuper'#39' AS RoleType'
      #9#9',6 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_JobSuper'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Other'#39' AS RoleType'
      #9#9',8 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Other'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Owner'#39' AS RoleType'
      #9#9',3 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Owner'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Owner 2'#39' AS RoleType'
      #9#9',4 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Owner_2'
      #9'WHERE JD.ID = @JOBID'
      #9')'
      ''
      'SELECT * '
      'FROM JobContacts '
      'WHERE Name IS NOT NULL'
      'ORDER BY Sort')
    Left = 41
    Top = 66
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryPOInfo: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'AJ.JobID'
      
        #9',SUBSTRING((SELECT ISNULL(CAST(PO.OrderReference AS VARCHAR(10)' +
        '),'#39#39')+'#39','#39' '
      #9'  FROM _MTO_PurchaseOrders PO'
      #9'  WHERE PO.JobID = AJ.JobID AND PO.ProductLine = '#39'Appliance'#39
      
        '  '#9'  GROUP BY ISNULL(CAST(PO.OrderReference AS VARCHAR(10)),'#39#39') ' +
        'FOR XML PATH('#39#39')), 1, (LEN((SELECT ISNULL(CAST(PO.OrderReference' +
        ' AS VARCHAR(10)),'#39#39')+'#39','#39' '
      #9'  FROM _MTO_PurchaseOrders PO'
      #9'  WHERE PO.JobID = AJ.JobID AND PO.ProductLine = '#39'Appliance'#39
      
        '  '#9'  GROUP BY ISNULL(CAST(PO.OrderReference AS VARCHAR(10)),'#39#39') ' +
        'FOR XML PATH('#39#39')))-1)) AS OrderRefs'
      'FROM dbo.Appliance_Jobs AS AJ'
      'WHERE AJ.JobID = :JobID')
    Left = 305
    Top = 506
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryPOSummary: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'PO_Num'
      
        #9',CASE WHEN InstallPO =  1 THEN '#39'Install'#39' ELSE '#39'Product'#39' END AS ' +
        'POType'
      #9',SUM(Amount) AS Amount'
      'FROM _MTO_PurchaseOrders'
      'WHERE JobID = :JobID AND ProductLine = '#39'Appliance'#39
      'GROUP BY '
      #9'PO_Num'
      #9',CASE WHEN InstallPO =  1 THEN '#39'Install'#39' ELSE '#39'Product'#39' END'
      
        'ORDER BY ISNULL(CASE WHEN InstallPO =  1 THEN '#39'Install'#39' ELSE '#39'Pr' +
        'oduct'#39' END,0) DESC')
    Left = 265
    Top = 132
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datApplianceJobs: TFDQuery
    BeforePost = datApplianceJobsBeforePost
    OnCalcFields = datApplianceJobsCalcFields
    CachedUpdates = True
    Connection = dmApplianceTracking.conMPCS
    SQL.Strings = (
      'SELECT'
      #9'App_Job_ID'
      #9',JobID'
      #9',Finalized_Amount'
      #9',ProductAmount'
      #9',SalesTaxAmount'
      #9',FreightAmount'
      #9',InstallAmount'
      #9',DiscountAmount'
      #9',Order_Number'
      #9',Ordered_Date'
      #9',Order_Requested_Date'
      #9',Order_Available_Date'
      #9',BillingContactID'
      'FROM Appliance_Jobs'
      'WHERE App_Job_ID = :ApplianceID')
    Left = 265
    Top = 74
    ParamData = <
      item
        Name = 'APPLIANCEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datApplianceJobsApp_Job_ID: TFDAutoIncField
      FieldName = 'App_Job_ID'
      Origin = 'App_Job_ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datApplianceJobsJobID: TIntegerField
      FieldName = 'JobID'
      Origin = 'JobID'
    end
    object datApplianceJobsFinalized_Amount: TFMTBCDField
      FieldName = 'Finalized_Amount'
      Origin = 'Finalized_Amount'
      Precision = 18
      Size = 2
    end
    object datApplianceJobsProductAmount: TCurrencyField
      FieldName = 'ProductAmount'
      Origin = 'ProductAmount'
    end
    object datApplianceJobsSalesTaxAmount: TCurrencyField
      FieldName = 'SalesTaxAmount'
      Origin = 'SalesTaxAmount'
    end
    object datApplianceJobsFreightAmount: TCurrencyField
      FieldName = 'FreightAmount'
      Origin = 'FreightAmount'
    end
    object datApplianceJobsInstallAmount: TCurrencyField
      FieldName = 'InstallAmount'
      Origin = 'InstallAmount'
    end
    object datApplianceJobsDiscountAmount: TFMTBCDField
      FieldName = 'DiscountAmount'
      Origin = 'DiscountAmount'
      Precision = 18
      Size = 2
    end
    object datApplianceJobsOrder_Number: TWideStringField
      FieldName = 'Order_Number'
      Origin = 'Order_Number'
      Size = 50
    end
    object datApplianceJobsOrdered_Date: TSQLTimeStampField
      FieldName = 'Ordered_Date'
      Origin = 'Ordered_Date'
    end
    object datApplianceJobsOrder_Requested_Date: TSQLTimeStampField
      FieldName = 'Order_Requested_Date'
      Origin = 'Order_Requested_Date'
    end
    object datApplianceJobsOrder_Available_Date: TSQLTimeStampField
      FieldName = 'Order_Available_Date'
      Origin = 'Order_Available_Date'
    end
    object datApplianceJobsBillingContactID: TIntegerField
      FieldName = 'BillingContactID'
      Origin = 'BillingContactID'
    end
    object datApplianceJobsContractLessDiscount: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'ContractLessDiscount'
    end
    object datApplianceJobsContractDiff: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'ContractDiff'
    end
    object datApplianceJobsCalcTotalContract: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'CalcTotalContract'
    end
  end
end
