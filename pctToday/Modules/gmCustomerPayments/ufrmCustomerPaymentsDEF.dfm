object frmCustomerPaymentsDEF: TfrmCustomerPaymentsDEF
  Left = 2104
  Top = 53
  Caption = 'Payment DEF'
  ClientHeight = 710
  ClientWidth = 900
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 900
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCustomerPayments.ButtonImageList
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
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object pnlCustomerPayment: TJvCaptionPanel
    Left = 0
    Top = 154
    Width = 900
    Height = 232
    Align = alTop
    Buttons = []
    Caption = 'Payment Received'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label10: TLabel
      Left = 45
      Top = 28
      Width = 53
      Height = 13
      Alignment = taRightJustify
      Caption = 'Payment #'
    end
    object Label11: TLabel
      Left = 61
      Top = 55
      Width = 37
      Height = 13
      Alignment = taRightJustify
      Caption = 'Amount'
      FocusControl = edtAmount
    end
    object Label12: TLabel
      Left = 28
      Top = 82
      Width = 70
      Height = 13
      Alignment = taRightJustify
      Caption = 'Received Date'
      FocusControl = edtReceived
    end
    object Label13: TLabel
      Left = 250
      Top = 28
      Width = 81
      Height = 13
      Alignment = taRightJustify
      Caption = 'Payment Method'
    end
    object Label14: TLabel
      Left = 281
      Top = 55
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Reference'
      FocusControl = edtReference
    end
    object Label15: TLabel
      Left = 70
      Top = 109
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Notes'
      FocusControl = mNotes
    end
    object Label16: TLabel
      Left = 584
      Top = 28
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged By'
      FocusControl = edtLoggedBy
    end
    object Label17: TLabel
      Left = 573
      Top = 55
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged Date'
      FocusControl = edtLoggedDate
    end
    object Label18: TLabel
      Left = 9
      Top = 204
      Width = 89
      Height = 13
      Caption = 'Support Document'
    end
    object edtAmount: TcxDBCurrencyEdit
      Left = 104
      Top = 52
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsPayment
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 85
    end
    object edtReceived: TcxDBDateEdit
      Left = 104
      Top = 79
      DataBinding.DataField = 'Received'
      DataBinding.DataSource = dsPayment
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 2
      Width = 85
    end
    object edtReference: TcxDBTextEdit
      Left = 337
      Top = 52
      DataBinding.DataField = 'Reference'
      DataBinding.DataSource = dsPayment
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 175
    end
    object mNotes: TcxDBMemo
      Left = 104
      Top = 106
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsPayment
      Properties.ScrollBars = ssVertical
      TabOrder = 5
      Height = 89
      Width = 621
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 640
      Top = 25
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsPayment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 85
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 640
      Top = 52
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsPayment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 85
    end
    object edtID: TcxDBTextEdit
      Left = 104
      Top = 25
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsPayment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 85
    end
    object cbMethodID: TcxDBLookupComboBox
      Left = 337
      Top = 25
      DataBinding.DataField = 'MethodID'
      DataBinding.DataSource = dsPayment
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Method'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMethod
      TabOrder = 3
      Width = 175
    end
    object edtSupportDocument: TcxDBHyperLinkEdit
      Left = 104
      Top = 201
      DataBinding.DataField = 'SupportDocument'
      DataBinding.DataSource = dsPayment
      Properties.Alignment.Horz = taCenter
      Properties.UsePrefix = upNever
      TabOrder = 8
      Width = 621
    end
    object btnClear: TButton
      Left = 731
      Top = 202
      Width = 37
      Height = 19
      Hint = 'Clear Doc'
      ImageIndex = 11
      Images = dmCustomerPayments.ButtonImageList
      TabOrder = 9
      OnClick = btnClearClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 900
    Height = 113
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label1: TLabel
      Left = 17
      Top = 27
      Width = 25
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job#'
    end
    object Label2: TLabel
      Left = 138
      Top = 27
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
      FocusControl = edtJobName
    end
    object Label3: TLabel
      Left = 133
      Top = 54
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
      FocusControl = edtContractor
    end
    object Label4: TLabel
      Left = 157
      Top = 81
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Buyer'
      FocusControl = edtBuyer
    end
    object Label5: TLabel
      Left = 452
      Top = 27
      Width = 30
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street'
      FocusControl = edtStreetNum
    end
    object Label6: TLabel
      Left = 412
      Top = 54
      Width = 70
      Height = 13
      Alignment = taRightJustify
      Caption = 'Suite P.O. Box'
      FocusControl = edtSuitePOBox
      WordWrap = True
    end
    object Label7: TLabel
      Left = 463
      Top = 81
      Width = 19
      Height = 13
      Alignment = taRightJustify
      Caption = 'City'
      FocusControl = edtJobLocation
    end
    object Label8: TLabel
      Left = 620
      Top = 81
      Width = 26
      Height = 13
      Alignment = taRightJustify
      Caption = 'State'
      FocusControl = edtState
    end
    object Label9: TLabel
      Left = 699
      Top = 81
      Width = 14
      Height = 13
      Alignment = taRightJustify
      Caption = 'Zip'
      FocusControl = edtZip
    end
    object edtJobName: TcxDBTextEdit
      Left = 191
      Top = 24
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtContractor: TcxDBTextEdit
      Left = 191
      Top = 51
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtBuyer: TcxDBTextEdit
      Left = 191
      Top = 78
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object edtJobNum: TcxDBTextEdit
      Left = 48
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 69
    end
    object edtStreetNum: TcxDBTextEdit
      Left = 488
      Top = 24
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 65
    end
    object edtStreetName: TcxDBTextEdit
      Left = 559
      Top = 24
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 217
    end
    object edtSuitePOBox: TcxDBTextEdit
      Left = 488
      Top = 51
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 67
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 488
      Top = 78
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 121
    end
    object edtState: TcxDBTextEdit
      Left = 652
      Top = 78
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 33
    end
    object edtZip: TcxDBTextEdit
      Left = 719
      Top = 78
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 57
    end
  end
  object pnlPayments: TJvCaptionPanel
    Left = 0
    Top = 386
    Width = 900
    Height = 324
    Align = alClient
    Buttons = []
    Caption = 'Payment Allocation'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdPayments: TcxGrid
      Left = 1
      Top = 24
      Width = 892
      Height = 293
      Align = alClient
      TabOrder = 0
      object tvPayments: TcxGridDBTableView
        OnEditing = tvPaymentsEditing
        DataController.DataSource = dsPayments
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ProductID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPaymentsJobNum
          end
          item
            Format = '$,0.00;($0.00)'
            Kind = skSum
            Column = tvPaymentsAmount
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCustomerPayments.styOddRow
        object tvPaymentsPaymentID: TcxGridDBColumn
          Caption = 'Payment ID'
          DataBinding.FieldName = 'PaymentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPaymentsProductID: TcxGridDBColumn
          Caption = 'Product ID'
          DataBinding.FieldName = 'ProductID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPaymentsProductLineID: TcxGridDBColumn
          Caption = 'Product Line ID'
          DataBinding.FieldName = 'ProductLineID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPaymentsJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPaymentsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvPaymentsProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvPaymentsProductLineStylesGetContentStyle
          Width = 110
        end
        object tvPaymentsAmount: TcxGridDBColumn
          DataBinding.FieldName = 'Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvPaymentsApplicationID: TcxGridDBColumn
          Caption = 'Application'
          DataBinding.FieldName = 'ApplicationID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Application'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsApplication
          HeaderAlignmentHorz = taCenter
          Width = 111
        end
        object tvPaymentsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 303
        end
        object tvPaymentsLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPaymentsLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPaymentsStageDate: TcxGridDBColumn
          Caption = 'Stage Date'
          DataBinding.FieldName = 'StageDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPaymentsStage: TcxGridDBColumn
          Caption = 'Current Stage'
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvPayments: TcxGridLevel
        GridView = tvPayments
      end
    end
  end
  object alDB: TActionList
    Images = dmCustomerPayments.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 264
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object dsPayment: TDataSource
    DataSet = datPayment
    Left = 264
    Top = 296
  end
  object datPayment: TFDQuery
    AfterOpen = datPaymentAfterOpen
    BeforePost = datPaymentBeforePost
    AfterPost = datPaymentAfterPost
    OnNewRecord = datPaymentNewRecord
    Connection = dmCustomerPayments.conMPCS
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.JobNum'
      #9',P.Amount'
      #9',P.Received'
      #9',P.MethodID'
      #9',P.Reference'
      #9',P.Notes'
      #9',P.SupportDocument'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      'FROM CustomerPayment P'
      'WHERE P.ID = :PaymentID')
    Left = 264
    Top = 249
    ParamData = <
      item
        Name = 'PAYMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJobInfo: TFDQuery
    Connection = dmCustomerPayments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBNUM INT = :JobNum'
      'DECLARE @JOBID INT'
      ''
      
        'SET @JOBID = (SELECT ID FROM PCJobData WHERE JobNum = @JOBNUM AN' +
        'D PART IN ('#39#39','#39'A'#39'))'
      ''
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Job_Name'
      #9',JD.ContractorID'
      #9',C.Name AS Contractor'
      #9',JD.Buyer'
      #9',JD.Comments'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.SuitePOBox'
      #9',JD.Job_Location '
      #9',CTL.State'
      #9',CTL.Zip'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE JD.ID = @JOBID')
    Left = 24
    Top = 97
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 37537
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 56
    Top = 97
  end
  object qryMethod: TFDQuery
    Connection = dmCustomerPayments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CustomerPaymentMethod'
      'ORDER BY Method')
    Left = 668
    Top = 215
  end
  object dsMethod: TDataSource
    DataSet = qryMethod
    Left = 668
    Top = 279
  end
  object datPayments: TFDQuery
    CachedUpdates = True
    Connection = dmCustomerPayments.conMPCS
    SQL.Strings = (
      'DECLARE @PAYMENTID INT = :PaymentID       '
      'DECLARE @JOBNUM INT = :JobNum   '
      ''
      'DECLARE @TABLE TABLE '
      #9'(PaymentID INT'
      #9',JobNum INT'
      #9',Part NVARCHAR(10)'
      #9',ProductID INT'
      #9',ProductLineID INT'
      #9',ApplicationID INT'
      #9',ProductLine NVARCHAR(50)'
      #9',Stage NVARCHAR(50)'
      #9',StageDate DATETIME'
      #9',Amount MONEY'
      #9',Comments NVARCHAR(150)'
      #9',LoggedBy NVARCHAR(50)'
      #9',LoggedDate DATETIME)'
      ''
      'DECLARE @FOUND INT'
      ''
      
        'SET @FOUND = (SELECT COUNT(*) FROM CustomerPayments WHERE Paymen' +
        'tID = @PAYMENTID)'
      'IF @FOUND = 0'
      'BEGIN'
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT '
      #9#9'CP.PaymentID'
      #9#9',P.JobNum'
      #9#9',P.Part'
      #9#9',P.ID AS ProductID'
      #9#9',1 AS ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9','#39'Cabinets'#39' AS ProductLine'
      #9#9',S.CabinetJobStage AS Stage'
      #9#9',S.CabinetJobStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM PCJobData P'
      #9#9'INNER JOIN customteamlog CTL ON CTL.jobnum = P.ID'
      #9#9'INNER JOIN vCabinetStagewithIdx S ON S.ID = P.ID'
      
        #9#9'LEFT OUTER JOIN CustomerPayments CP ON CP.PaymentID = @PAYMENT' +
        'ID AND CP.ProductLineID = 1'
      #9'WHERE P.JobNum  = @JOBNUM'
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT '
      #9#9'CP.PaymentID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',2 AS ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9','#39'Appliance'#39' AS ProductLine'
      #9#9',S.ApplianceStage AS Stage'
      #9#9',S.ApplianceStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM Appliance_Jobs P '
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9#9'INNER JOIN vApplianceStage S ON S.App_Job_ID = P.App_Job_ID'
      
        #9#9'LEFT OUTER JOIN CustomerPayments CP ON CP.PaymentID = @PAYMENT' +
        'ID AND CP.ProductLineID = 2'
      
        #9'WHERE JD.JobNum = @JOBNUM AND P.LostBid_Date IS NULL AND P.Lost' +
        'Sale_Date IS NULL'
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT'
      #9#9'CP.PaymentID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',3 AS ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9','#39'Solid Surface'#39' AS ProductLine'
      #9#9',S.CounterTopStage AS Stage'
      #9#9',S.CounterTopStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM CounterTop_Jobs P '
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9#9'INNER JOIN vCounterTopStage S ON S.ID = P.ID'
      
        #9#9'LEFT OUTER JOIN CustomerPayments CP ON CP.PaymentID = @PAYMENT' +
        'ID AND CP.ProductLineID = 3'
      
        #9'WHERE JD.JobNum = @JOBNUM AND P.LostBid_Date IS NULL AND P.Lost' +
        'Sale_Date IS NULL'
      ''
      #9'INSERT INTO @TABLE'
      #9'SELECT '
      #9#9'CP.PaymentID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',5 AS ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9','#39'Tile'#39' AS ProductLine'
      #9#9',S.TileStage AS Stage'
      #9#9',S.TileStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM Tile_Jobs P '
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9#9'INNER JOIN vTileStage S ON S.ID = P.ID'
      
        #9#9'LEFT OUTER JOIN CustomerPayments CP ON CP.PaymentID = @PAYMENT' +
        'ID AND CP.ProductLineID = 5'
      
        #9'WHERE JD.JobNum = @JOBNUM AND P.LostBid_Date IS NULL AND P.Lost' +
        'Sale_Date IS NULL '
      ''
      #9'INSERT INTO @TABLE'
      #9'SELECT'
      #9#9'CP.PaymentID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',6 AS ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9','#39'Wood'#39' AS ProductLine'
      #9#9',S.WoodStage AS Stage'
      #9#9',S.WoodStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM Wood_Jobs P '
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9#9'INNER JOIN vWoodStage S ON S.ID = P.ID'
      
        #9#9'LEFT OUTER JOIN CustomerPayments CP ON CP.PaymentID = @PAYMENT' +
        'ID AND CP.ProductLineID = 6'
      
        #9'WHERE JD.JobNum = @JOBNUM AND P.LostBid_Date IS NULL AND P.Lost' +
        'Sale_Date IS NULL '
      ''
      #9'INSERT INTO @TABLE'
      #9'SELECT'
      #9#9'CP.PaymentID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',7 AS ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9','#39'Carpet'#39' AS ProductLine'
      #9#9',S.CarpetStage AS Stage'
      #9#9',S.CarpetStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM Carpet_Jobs P '
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9#9'INNER JOIN vCarpetStage S ON S.ID = P.ID'
      
        #9#9'LEFT OUTER JOIN CustomerPayments CP ON CP.PaymentID = @PAYMENT' +
        'ID AND CP.ProductLineID = 7'
      
        #9'WHERE JD.JobNum = @JOBNUM AND P.LostBid_Date IS NULL AND P.Lost' +
        'Sale_Date IS NULL '
      ''
      #9'INSERT INTO @TABLE'
      #9'SELECT'
      #9#9'CP.PaymentID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',8 AS ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9','#39'Window Covering'#39' AS ProductLine'
      #9#9',S.WindowStage AS Stage'
      #9#9',S.WindowStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM Window_Jobs P '
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9#9'INNER JOIN vWindowStage S ON S.ID = P.ID'
      
        #9#9'LEFT OUTER JOIN CustomerPayments CP ON CP.PaymentID = @PAYMENT' +
        'ID AND CP.ProductLineID = 8'
      
        #9'WHERE JD.JobNum = @JOBNUM AND P.LostBid_Date IS NULL AND P.Lost' +
        'Sale_Date IS NULL '
      ''
      #9'INSERT INTO @TABLE'
      #9'SELECT'
      #9#9'P.ID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',9 AS ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9','#39'Design Services'#39' AS ProductLine'
      #9#9',S.DesignStage AS Stage'
      #9#9',S.DesignStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM Design_Jobs P '
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9#9'INNER JOIN vDesignStage S ON S.ID = P.ID'
      
        #9#9'LEFT OUTER JOIN CustomerPayments CP ON CP.PaymentID = @PAYMENT' +
        'ID AND CP.ProductLineID = 9'
      
        #9'WHERE JD.JobNum = @JOBNUM AND P.LostBid_Date IS NULL AND P.Lost' +
        'Sale_Date IS NULL '
      'END'
      'ELSE'
      'BEGIN'
      #9'INSERT INTO @TABLE '
      #9'SELECT '
      #9#9'CP.PaymentID'
      #9#9',P.JobNum'
      #9#9',P.Part'
      #9#9',P.ID AS ProductID'
      #9#9',CP.ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9',PL.ProductLine'
      #9#9',S.CabinetJobStage AS Stage'
      #9#9',S.CabinetJobStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM CustomerPayments CP '
      #9#9'INNER JOIN PCJobData P ON P.ID = CP.ProductID'
      #9#9'INNER JOIN vCabinetStagewithIdx S ON S.ID = P.ID'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = CP.ProductLineID'
      #9'WHERE CP.PaymentID = @PAYMENTID AND CP.ProductLineID = 1'
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT '
      #9#9'CP.PaymentID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',CP.ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9',PL.ProductLine'
      #9#9',S.ApplianceStage AS Stage'
      #9#9',S.ApplianceStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM CustomerPayments CP'
      #9#9'INNER JOIN Appliance_Jobs P ON P.ID = CP.ProductID'
      #9#9'INNER JOIN vApplianceStage S ON S.App_Job_ID = P.App_Job_ID'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = CP.ProductLineID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9'WHERE CP.PaymentID = @PAYMENTID AND CP.ProductLineID = 2'
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT '
      #9#9'CP.PaymentID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',CP.ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9',PL.ProductLine'
      #9#9',S.CounterTopStage AS Stage'
      #9#9',S.CounterTopStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM CustomerPayments CP'
      #9#9'INNER JOIN CounterTop_Jobs P ON P.ID = CP.ProductID'
      #9#9'INNER JOIN vCounterTopStage S ON S.ID = P.ID'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = CP.ProductLineID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9'WHERE CP.PaymentID = @PAYMENTID AND CP.ProductLineID = 3'
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT '
      #9#9'CP.PaymentID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',CP.ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9',PL.ProductLine'
      #9#9',S.TileStage AS Stage'
      #9#9',S.TileStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM CustomerPayments CP'
      #9#9'INNER JOIN Tile_Jobs P ON P.ID = CP.ProductID'
      #9#9'INNER JOIN vTileStage S ON S.ID = P.ID'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = CP.ProductLineID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9'WHERE CP.PaymentID = @PAYMENTID AND CP.ProductLineID = 5'
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT '
      #9#9'CP.PaymentID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',CP.ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9',PL.ProductLine'
      #9#9',S.WoodStage AS Stage'
      #9#9',S.WoodStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM CustomerPayments CP'
      #9#9'INNER JOIN Wood_Jobs P ON P.ID = CP.ProductID'
      #9#9'INNER JOIN vWoodStage S ON S.ID = P.ID'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = CP.ProductLineID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9'WHERE CP.PaymentID = @PAYMENTID AND CP.ProductLineID = 6'
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT '
      #9#9'CP.PaymentID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',CP.ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9',PL.ProductLine'
      #9#9',S.CarpetStage AS Stage'
      #9#9',S.CarpetStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM CustomerPayments CP'
      #9#9'INNER JOIN Carpet_Jobs P ON P.ID = CP.ProductID'
      #9#9'INNER JOIN vCarpetStage S ON S.ID = P.ID'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = CP.ProductLineID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9'WHERE CP.PaymentID = @PAYMENTID AND CP.ProductLineID = 7'
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT '
      #9#9'CP.PaymentID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',CP.ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9',PL.ProductLine'
      #9#9',S.WindowStage AS Stage'
      #9#9',S.WindowStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM CustomerPayments CP'
      #9#9'INNER JOIN Window_Jobs P ON P.ID = CP.ProductID'
      #9#9'INNER JOIN vWindowStage S ON S.ID = P.ID'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = CP.ProductLineID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9'WHERE CP.PaymentID = @PAYMENTID AND CP.ProductLineID = 8'
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT '
      #9#9'CP.PaymentID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',P.ID AS ProductID'
      #9#9',CP.ProductLineID'
      #9#9',CP.ApplicationID'
      #9#9',PL.ProductLine'
      #9#9',S.DesignStage AS Stage'
      #9#9',S.DesignStageDate AS StageDate'
      #9#9',CP.Amount'
      #9#9',CP.Comments'
      #9#9',CP.LoggedBy'
      #9#9',CP.LoggedDate'
      #9'FROM CustomerPayments CP'
      #9#9'INNER JOIN Design_Jobs P ON P.ID = CP.ProductID'
      #9#9'INNER JOIN vDesignStage S ON S.ID = P.ID'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = CP.ProductLineID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = P.JobID '
      #9'WHERE CP.PaymentID = @PAYMENTID AND CP.ProductLineID = 9'
      'END'
      ''
      'SELECT * FROM @TABLE ORDER BY JobNum, Part, ProductLineID'
      '')
    Left = 80
    Top = 474
    ParamData = <
      item
        Name = 'PAYMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 37537
      end>
  end
  object dsPayments: TDataSource
    DataSet = datPayments
    Left = 80
    Top = 538
  end
  object updPayments: TFDCommand
    Connection = dmCustomerPayments.conMPCS
    CommandText.Strings = (
      'DECLARE @PAYMENTID INT = :PaymentID'
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'
      'DECLARE @APPLICATIONID INT = :ApplicationID'
      'DECLARE @AMOUNT MONEY = :Amount'
      'DECLARE @COMMENTS NVARCHAR(150) = :Comments'
      'DECLARE @LOGGEDBY NVARCHAR(50) = :LoggedBy'
      'DECLARE @LOGGEDDATE DATETIME = :LoggedDate'
      ''
      'DECLARE @FOUND INT'
      ''
      
        'SET @FOUND = (SELECT COUNT(*) FROM CustomerPayments WHERE Paymen' +
        'tID = @PAYMENTID AND ProductID = @PRODUCTID AND ProductLineID = ' +
        '@PRODUCTLINEID)'
      ''
      'IF @FOUND > 0'
      'BEGIN'
      #9'UPDATE CustomerPayments '
      #9#9'SET Amount = @AMOUNT'
      #9#9#9',ApplicationID = @APPLICATIONID'
      #9#9#9',Comments = @COMMENTS'
      #9#9#9',LoggedBy = @LOGGEDBY'
      #9#9#9',LoggedDate = @LOGGEDDATE'
      
        #9'WHERE PaymentID = @PAYMENTID AND ProductID = @PRODUCTID AND Pro' +
        'ductLineID = @PRODUCTLINEID'
      'END'
      'ELSE'
      'BEGIN'
      #9'IF @AMOUNT <> 0'
      #9'BEGIN'
      #9#9'INSERT INTO CustomerPayments VALUES'
      
        #9#9#9'(@PAYMENTID, @PRODUCTLINEID, @PRODUCTID, @APPLICATIONID, @AMO' +
        'UNT, @COMMENTS, @LOGGEDBY, @LOGGEDDATE)'
      #9'END'
      'END'
      '')
    ParamData = <
      item
        Name = 'PAYMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'APPLICATIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AMOUNT'
        DataType = ftCurrency
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMMENTS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOGGEDBY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOGGEDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    Left = 360
    Top = 468
  end
  object qryApplication: TFDQuery
    Connection = dmCustomerPayments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CustomerPaymentApplication'
      'ORDER BY Application')
    Left = 180
    Top = 471
  end
  object dsApplication: TDataSource
    DataSet = qryApplication
    Left = 180
    Top = 503
  end
  object updDeposit: TFDCommand
    Connection = dmCustomerPayments.conMPCS
    CommandText.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @APPLICATIONID INT = :ApplicationID'
      'DECLARE @AMOUNT MONEY = :Amount'
      'DECLARE @RECEIVEDDATE DATETIME = :ReceivedDate'
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'
      ''
      'IF @APPLICATIONID IN (2)'
      'BEGIN'
      #9'IF @PRODUCTLINEID = 1'
      #9'BEGIN'
      #9#9'UPDATE PCJobData'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      #9'IF @PRODUCTLINEID = 2'
      #9'BEGIN'
      #9#9'UPDATE Appliance_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      #9'IF @PRODUCTLINEID = 3'
      #9'BEGIN'
      #9#9'UPDATE CounterTop_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      #9'IF @PRODUCTLINEID = 5'
      #9'BEGIN'
      #9#9'UPDATE Tile_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      #9'IF @PRODUCTLINEID = 6'
      #9'BEGIN'
      #9#9'UPDATE Wood_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      #9'IF @PRODUCTLINEID = 7'
      #9'BEGIN'
      #9#9'UPDATE Carpet_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      #9'IF @PRODUCTLINEID = 8'
      #9'BEGIN'
      #9#9'UPDATE Window_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      #9'IF @PRODUCTLINEID = 9'
      #9'BEGIN'
      #9#9'UPDATE Design_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      'END'
      ''
      'IF @APPLICATIONID = 1'
      'BEGIN'
      #9'UPDATE PCJobData'
      #9#9'SET Design_Deposit_Received = @RECEIVEDDATE'
      #9#9#9',Design_Deposit_Amount = @AMOUNT'
      #9'WHERE ID = @PRODUCTID'
      'END')
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'APPLICATIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AMOUNT'
        DataType = ftCurrency
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RECEIVEDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 360
    Top = 521
  end
  object updTotalDeposit: TFDCommand
    Connection = dmCustomerPayments.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBNUM INT = :JobNum'
      'DECLARE @RECEIVEDDATE DATETIME = :ReceivedDate'
      ''
      'UPDATE PCJobData SET Deposit_Amount = P.DepositAmount'
      'FROM PCJobData JD'
      
        #9'INNER JOIN (SELECT CPS.ProductID, SUM(CPS.Amount) AS DepositAmo' +
        'unt'
      #9'FROM CustomerPayment CP'
      #9#9'INNER JOIN CustomerPayments CPS ON CPS.PaymentID = CP.ID'
      #9#9'INNER JOIN PCJobData JD ON JD.ID = CPS.ProductID'
      #9'WHERE CP.JobNum = @JOBNUM AND CPS.ApplicationID = 2'
      #9'GROUP BY CPS.ProductID) P ON P.ProductID = JD.ID'
      ''
      
        'UPDATE PCJobData SET Design_Deposit_Amount = P.DesignDepositAmou' +
        'nt'
      'FROM PCJobData JD'
      
        #9'INNER JOIN (SELECT CPS.ProductID, SUM(CPS.Amount) AS DesignDepo' +
        'sitAmount'
      #9'FROM CustomerPayment CP'
      #9#9'INNER JOIN CustomerPayments CPS ON CPS.PaymentID = CP.ID'
      #9#9'INNER JOIN PCJobData JD ON JD.ID = CPS.ProductID'
      #9'WHERE CP.JobNum = @JOBNUM AND CPS.ApplicationID = 1'
      #9'GROUP BY CPS.ProductID) P ON P.ProductID = JD.ID'
      ''
      '--SELECT AP.JobID, AP.Deposit_Amount, P.DepositAmount'
      
        'UPDATE Appliance_Jobs SET Deposit_Amount = P.DepositAmount, Depo' +
        'sit_Received = @RECEIVEDDATE'
      'FROM Appliance_Jobs AP'
      #9'INNER JOIN'#9#9
      #9#9'(SELECT D.ProductID, SUM(D.Amount) AS DepositAmount '
      #9#9'FROM CustomerPayments D '
      #9#9#9'INNER JOIN CustomerPayment H ON H.ID = D.PaymentID'
      
        #9#9'WHERE H.JobNum = @JOBNUM AND ApplicationID = 2 AND ProductLine' +
        'ID = 2'
      #9#9'GROUP BY D.ProductID) P ON P.ProductID = AP.ID'
      'WHERE ISNULL(AP.Deposit_Amount,0) <> ISNULL(P.DepositAmount,0)'
      ''
      '--SELECT CT.JobID, CT.Deposit_Amount, P.DepositAmount'
      
        'UPDATE CounterTop_Jobs SET Deposit_Amount = P.DepositAmount, Dep' +
        'osit_Received = @RECEIVEDDATE'
      'FROM CounterTop_Jobs CT'
      #9'INNER JOIN'#9#9
      #9#9'(SELECT D.ProductID, SUM(D.Amount) AS DepositAmount '
      #9#9'FROM CustomerPayments D '
      #9#9#9'INNER JOIN CustomerPayment H ON H.ID = D.PaymentID'
      
        #9#9'WHERE H.JobNum = @JOBNUM AND ApplicationID = 2 AND ProductLine' +
        'ID = 3'
      #9#9'GROUP BY D.ProductID) P ON P.ProductID = CT.ID'
      'WHERE ISNULL(CT.Deposit_Amount,0) <> ISNULL(P.DepositAmount,0)'
      ''
      '--SELECT FL.JobID, FL.Deposit_Amount, P.DepositAmount'
      
        'UPDATE Floor_Jobs SET Deposit_Amount = P.DepositAmount, Deposit_' +
        'Received = @RECEIVEDDATE'
      'FROM Floor_Jobs FL'
      #9'INNER JOIN'#9#9
      #9#9'(SELECT D.ProductID, SUM(D.Amount) AS DepositAmount '
      #9#9'FROM CustomerPayments D '
      #9#9#9'INNER JOIN CustomerPayment H ON H.ID = D.PaymentID'
      
        #9#9'WHERE H.JobNum = @JOBNUM AND ApplicationID = 2 AND ProductLine' +
        'ID = 4'
      #9#9'GROUP BY D.ProductID) P ON P.ProductID = FL.ID'
      'WHERE ISNULL(FL.Deposit_Amount,0) <> ISNULL(P.DepositAmount,0)'
      ''
      '--SELECT TL.JobID, TL.Deposit_Amount, P.DepositAmount'
      
        'UPDATE Tile_Jobs SET Deposit_Amount = P.DepositAmount, Deposit_R' +
        'eceived = @RECEIVEDDATE'
      'FROM Tile_Jobs TL'
      #9'INNER JOIN'#9#9
      #9#9'(SELECT D.ProductID, SUM(D.Amount) AS DepositAmount '
      #9#9'FROM CustomerPayments D '
      #9#9#9'INNER JOIN CustomerPayment H ON H.ID = D.PaymentID'
      
        #9#9'WHERE H.JobNum = @JOBNUM AND ApplicationID = 2 AND ProductLine' +
        'ID = 5'
      #9#9'GROUP BY D.ProductID) P ON P.ProductID = TL.ID'
      'WHERE ISNULL(TL.Deposit_Amount,0) <> ISNULL(P.DepositAmount,0)'
      ''
      '--SELECT WD.JobID, WD.Deposit_Amount, P.DepositAmount'
      
        'UPDATE Wood_Jobs SET Deposit_Amount = P.DepositAmount, Deposit_R' +
        'eceived = @RECEIVEDDATE'
      'FROM Wood_Jobs WD'
      #9'INNER JOIN'#9#9
      #9#9'(SELECT D.ProductID, SUM(D.Amount) AS DepositAmount '
      #9#9'FROM CustomerPayments D '
      #9#9#9'INNER JOIN CustomerPayment H ON H.ID = D.PaymentID'
      
        #9#9'WHERE H.JobNum = @JOBNUM AND ApplicationID = 2 AND ProductLine' +
        'ID = 6'
      #9#9'GROUP BY D.ProductID) P ON P.ProductID = WD.ID'
      'WHERE ISNULL(WD.Deposit_Amount,0) <> ISNULL(P.DepositAmount,0)'
      ''
      '--SELECT CP.JobID, CP.Deposit_Amount, P.DepositAmount'
      
        'UPDATE Carpet_Jobs SET Deposit_Amount = P.DepositAmount, Deposit' +
        '_Received = @RECEIVEDDATE'
      'FROM Carpet_Jobs CP'
      #9'INNER JOIN'#9#9
      #9#9'(SELECT D.ProductID, SUM(D.Amount) AS DepositAmount '
      #9#9'FROM CustomerPayments D '
      #9#9#9'INNER JOIN CustomerPayment H ON H.ID = D.PaymentID'
      
        #9#9'WHERE H.JobNum = @JOBNUM AND ApplicationID = 2 AND ProductLine' +
        'ID = 7'
      #9#9'GROUP BY D.ProductID) P ON P.ProductID = CP.ID'
      'WHERE ISNULL(CP.Deposit_Amount,0) <> ISNULL(P.DepositAmount,0)'
      ''
      '--SELECT WC.JobID, WC.Deposit_Amount, P.DepositAmount'
      
        'UPDATE Window_Jobs SET Deposit_Amount = P.DepositAmount, Deposit' +
        '_Received = @RECEIVEDDATE'
      'FROM Window_Jobs WC'
      #9'INNER JOIN'#9#9
      #9#9'(SELECT D.ProductID, SUM(D.Amount) AS DepositAmount '
      #9#9'FROM CustomerPayments D '
      #9#9#9'INNER JOIN CustomerPayment H ON H.ID = D.PaymentID'
      
        #9#9'WHERE H.JobNum = @JOBNUM AND ApplicationID = 2 AND ProductLine' +
        'ID = 8'
      #9#9'GROUP BY D.ProductID) P ON P.ProductID = WC.ID'
      'WHERE ISNULL(WC.Deposit_Amount,0) <> ISNULL(P.DepositAmount,0)'
      ''
      '--SELECT DS.JobID, DS.Deposit_Amount, P.DepositAmount'
      
        'UPDATE Design_Jobs SET Deposit_Amount = P.DepositAmount, Deposit' +
        '_Received = @RECEIVEDDATE'
      'FROM Design_Jobs DS'
      #9'INNER JOIN'#9#9
      #9#9'(SELECT D.ProductID, SUM(D.Amount) AS DepositAmount '
      #9#9'FROM CustomerPayments D '
      #9#9#9'INNER JOIN CustomerPayment H ON H.ID = D.PaymentID'
      
        #9#9'WHERE H.JobNum = @JOBNUM AND ApplicationID = 2 AND ProductLine' +
        'ID = 9'
      #9#9'GROUP BY D.ProductID) P ON P.ProductID = DS.ID'
      'WHERE ISNULL(DS.Deposit_Amount,0) <> ISNULL(P.DepositAmount,0)'
      '')
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RECEIVEDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    Left = 352
    Top = 586
  end
end
