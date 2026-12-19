object frmCustomerPaymentSummary: TfrmCustomerPaymentSummary
  Left = 0
  Top = 0
  Caption = 'Payment Summary'
  ClientHeight = 827
  ClientWidth = 1075
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1075
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 8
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
    end
    object btnAddPayment: TButton
      Left = 32
      Top = 8
      Width = 88
      Height = 25
      Caption = 'Add Payment'
      TabOrder = 1
      OnClick = btnAddPaymentClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1075
    Height = 122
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
    TabOrder = 1
    object Label1: TLabel
      Left = 17
      Top = 27
      Width = 25
      Height = 15
      Alignment = taRightJustify
      Caption = 'Job#'
    end
    object Label2: TLabel
      Left = 146
      Top = 27
      Width = 53
      Height = 15
      Alignment = taRightJustify
      Caption = 'Job Name'
      FocusControl = edtJobName
    end
    object Label3: TLabel
      Left = 142
      Top = 56
      Width = 57
      Height = 15
      Alignment = taRightJustify
      Caption = 'Contractor'
      FocusControl = edtContractor
    end
    object Label4: TLabel
      Left = 169
      Top = 85
      Width = 30
      Height = 15
      Alignment = taRightJustify
      Caption = 'Buyer'
      FocusControl = edtBuyer
    end
    object Label5: TLabel
      Left = 448
      Top = 27
      Width = 30
      Height = 15
      Alignment = taRightJustify
      Caption = 'Street'
      FocusControl = edtStreetNum
    end
    object Label6: TLabel
      Left = 433
      Top = 48
      Width = 45
      Height = 30
      Alignment = taRightJustify
      Caption = 'Suite P.O. Box'
      FocusControl = edtSuitePOBox
      WordWrap = True
    end
    object Label7: TLabel
      Left = 457
      Top = 85
      Width = 21
      Height = 15
      Alignment = taRightJustify
      Caption = 'City'
      FocusControl = edtJobLocation
    end
    object Label8: TLabel
      Left = 619
      Top = 85
      Width = 26
      Height = 15
      Alignment = taRightJustify
      Caption = 'State'
      FocusControl = edtState
    end
    object Label9: TLabel
      Left = 692
      Top = 85
      Width = 17
      Height = 15
      Alignment = taRightJustify
      Caption = 'Zip'
      FocusControl = edtZip
    end
    object edtJobName: TcxDBTextEdit
      Left = 205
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
      Left = 205
      Top = 53
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtBuyer: TcxDBTextEdit
      Left = 205
      Top = 82
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object edtStreetNum: TcxDBTextEdit
      Left = 484
      Top = 24
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 65
    end
    object edtStreetName: TcxDBTextEdit
      Left = 555
      Top = 24
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 217
    end
    object edtSuitePOBox: TcxDBTextEdit
      Left = 484
      Top = 53
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 67
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 484
      Top = 82
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 121
    end
    object edtState: TcxDBTextEdit
      Left = 651
      Top = 82
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 33
    end
    object edtZip: TcxDBTextEdit
      Left = 715
      Top = 82
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 57
    end
    object edtJobNum: TcxDBTextEdit
      Left = 48
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 69
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 163
    Width = 1075
    Height = 249
    Align = alTop
    Buttons = []
    Caption = 'Payment Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdInfo: TcxGrid
      Left = 1
      Top = 24
      Width = 1067
      Height = 218
      Align = alClient
      TabOrder = 0
      object tvInfo: TcxGridDBTableView
        OnDblClick = tvInfoDblClick
        OnEditing = tvInfoEditing
        DataController.DataSource = dsInfo
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvInfoID
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvInfoAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvInfoID
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvInfoAmount
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCustomerPayments.styOddRow
        OnCustomDrawColumnHeader = tvInfoCustomDrawColumnHeader
        object tvInfoID: TcxGridDBColumn
          Caption = 'Payment #'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
        object tvInfoAmount: TcxGridDBColumn
          Caption = 'Payment Amount'
          DataBinding.FieldName = 'Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvInfoMethod: TcxGridDBColumn
          Caption = 'Payment Method'
          DataBinding.FieldName = 'Method'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 106
        end
        object tvInfoReference: TcxGridDBColumn
          Caption = 'Payment Reference'
          DataBinding.FieldName = 'Reference'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 167
        end
        object tvInfoReceived: TcxGridDBColumn
          Caption = 'Payment Received'
          DataBinding.FieldName = 'Received'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvInfoJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvInfoMethodID: TcxGridDBColumn
          DataBinding.FieldName = 'MethodID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvInfoNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          PropertiesClassName = 'TcxBlobEditProperties'
          Properties.BlobEditKind = bekMemo
          Properties.BlobPaintStyle = bpsText
          HeaderAlignmentHorz = taCenter
          Width = 215
        end
        object tvInfoSupportDocument: TcxGridDBColumn
          Caption = 'Support Document'
          DataBinding.FieldName = 'SupportDocument'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          HeaderAlignmentHorz = taCenter
          Width = 310
        end
        object tvInfoLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvInfoLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
      end
      object lvInfo: TcxGridLevel
        GridView = tvInfo
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 412
    Width = 1075
    Height = 415
    Align = alClient
    Buttons = []
    Caption = 'Payment Breakdown'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdBreakdown: TcxGrid
      Left = 1
      Top = 24
      Width = 1067
      Height = 384
      Align = alClient
      TabOrder = 0
      object tvBreakdown: TcxGridDBTableView
        OnEditing = tvBreakdownEditing
        DataController.DataSource = dsBreakdown
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvBreakdownPaidAmount
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvBreakdownBalanceDue
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvBreakdownFinalizedAmount
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvBreakdownJobNum
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCustomerPayments.styOddRow
        OnCustomDrawColumnHeader = tvBreakdownCustomDrawColumnHeader
        object tvBreakdownJobNum: TcxGridDBColumn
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
        object tvBreakdownPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvBreakdownProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvBreakdownProductLineStylesGetContentStyle
          Width = 145
        end
        object tvBreakdownFinalizedAmount: TcxGridDBColumn
          Caption = 'Finalized Amount'
          DataBinding.FieldName = 'FinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvBreakdownPaidAmount: TcxGridDBColumn
          Caption = 'Paid Amount'
          DataBinding.FieldName = 'PaymentAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvBreakdownBalanceDue: TcxGridDBColumn
          Caption = 'Balance Due'
          DataBinding.ValueType = 'Float'
          DataBinding.Expression = #1'[Finalized Amount]-[Paid Amount]'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvBreakdownProductStage: TcxGridDBColumn
          Caption = 'Product Stage'
          DataBinding.FieldName = 'ProductStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvBreakdownScheduleDeliveryDate: TcxGridDBColumn
          Caption = 'Schedule Delivery Date'
          DataBinding.FieldName = 'ScheduleDeliveryDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvBreakdownScheduleInstallCompleteDate: TcxGridDBColumn
          Caption = 'Schedule Install Complete Date'
          DataBinding.FieldName = 'ScheduleInstallCompleteDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvBreakdownDeliveryDate: TcxGridDBColumn
          Caption = 'Delivery Date'
          DataBinding.FieldName = 'DeliveryDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
      end
      object lvBreakdown: TcxGridLevel
        GridView = tvBreakdown
      end
    end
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
    Left = 96
    Top = 97
  end
  object qryInfo: TFDQuery
    Connection = dmCustomerPayments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.ID'
      #9',P.JobNum'
      #9',P.Amount'
      #9',P.Received'
      #9',P.MethodID'
      #9',M.Method'
      #9',P.Reference'
      #9',P.Notes'
      #9',P.SupportDocument'
      #9',P.LoggedBy'
      #9',P.LoggedDate'#9
      'FROM CustomerPayment P'
      #9'LEFT OUTER JOIN CustomerPaymentMethod M ON M.ID = P.MethodID'
      ' WHERE P.JobNum = :JobNum')
    Left = 232
    Top = 288
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 37537
      end>
  end
  object dsInfo: TDataSource
    DataSet = qryInfo
    Left = 288
    Top = 288
  end
  object qryBreakdown: TFDQuery
    Connection = dmCustomerPayments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBNUM INT = :Jobnum'
      'SELECT P.JobNum'
      #9',P.ProductLineID'
      #9',P.PaymentAmount'
      #9',PL.ProductLine'
      #9',CASE '
      #9#9'WHEN P.ProductLineID = 1 THEN C.Part'
      #9#9'WHEN P.ProductLineID = 2 THEN A.Part'
      #9#9'WHEN P.ProductLineID = 3 THEN S.Part'
      #9#9'WHEN P.ProductLineID = 5 THEN T.Part'
      #9#9'WHEN P.ProductLineID = 6 THEN W.Part'
      #9#9'WHEN P.ProductLineID = 7 THEN CP.Part'
      #9#9'WHEN P.ProductLineID = 8 THEN WD.Part'
      #9#9'WHEN P.ProductLineID = 9 THEN D.Part'
      #9' END AS Part'
      #9',CASE '
      #9#9'WHEN P.ProductLineID = 1 THEN C.FinalizedAmount'
      #9#9'WHEN P.ProductLineID = 2 THEN A.FinalizedAmount'
      #9#9'WHEN P.ProductLineID = 3 THEN S.FinalizedAmount'
      #9#9'WHEN P.ProductLineID = 5 THEN T.FinalizedAmount'
      #9#9'WHEN P.ProductLineID = 6 THEN W.FinalizedAmount'
      #9#9'WHEN P.ProductLineID = 7 THEN CP.FinalizedAmount'
      #9#9'WHEN P.ProductLineID = 8 THEN WD.FinalizedAmount'
      #9#9'WHEN P.ProductLineID = 9 THEN D.FinalizedAmount'
      #9' END AS FinalizedAmount'
      #9',CASE '
      #9#9'WHEN P.ProductLineID = 1 THEN C.ProductStage'
      #9#9'WHEN P.ProductLineID = 2 THEN A.ProductStage'
      #9#9'WHEN P.ProductLineID = 3 THEN S.ProductStage'
      #9#9'WHEN P.ProductLineID = 5 THEN T.ProductStage'
      #9#9'WHEN P.ProductLineID = 6 THEN W.ProductStage'
      #9#9'WHEN P.ProductLineID = 7 THEN CP.ProductStage'
      #9#9'WHEN P.ProductLineID = 8 THEN WD.ProductStage'
      #9#9'WHEN P.ProductLineID = 9 THEN D.ProductStage'
      #9' END AS ProductStage'
      #9',CASE '
      #9#9'WHEN P.ProductLineID = 1 THEN C.ScheduleDeliveryDate'
      #9#9'WHEN P.ProductLineID = 2 THEN A.ScheduleDeliveryDate'
      #9#9'WHEN P.ProductLineID = 3 THEN S.ScheduleDeliveryDate'
      #9#9'WHEN P.ProductLineID = 5 THEN T.ScheduleDeliveryDate'
      #9#9'WHEN P.ProductLineID = 6 THEN W.ScheduleDeliveryDate'
      #9#9'WHEN P.ProductLineID = 7 THEN CP.ScheduleDeliveryDate'
      #9#9'WHEN P.ProductLineID = 8 THEN WD.ScheduleDeliveryDate'
      #9#9'WHEN P.ProductLineID = 9 THEN D.ScheduleDeliveryDate'
      #9' END AS ScheduleDeliveryDate'
      #9',CASE '
      #9#9'WHEN P.ProductLineID = 1 THEN C.ScheduleInstallCompleteDate'
      #9#9'WHEN P.ProductLineID = 2 THEN A.ScheduleInstallCompleteDate'
      #9#9'WHEN P.ProductLineID = 3 THEN S.ScheduleInstallCompleteDate'
      #9#9'WHEN P.ProductLineID = 5 THEN T.ScheduleInstallCompleteDate'
      #9#9'WHEN P.ProductLineID = 6 THEN W.ScheduleInstallCompleteDate'
      #9#9'WHEN P.ProductLineID = 7 THEN CP.ScheduleInstallCompleteDate'
      #9#9'WHEN P.ProductLineID = 8 THEN WD.ScheduleInstallCompleteDate'
      #9#9'WHEN P.ProductLineID = 9 THEN D.ScheduleInstallCompleteDate'
      #9' END AS ScheduleInstallCompleteDate'
      #9',CASE '
      #9#9'WHEN P.ProductLineID = 1 THEN C.DeliveryDate'
      #9#9'WHEN P.ProductLineID = 2 THEN A.DeliveryDate'
      #9#9'WHEN P.ProductLineID = 3 THEN S.DeliveryDate'
      #9#9'WHEN P.ProductLineID = 5 THEN T.DeliveryDate'
      #9#9'WHEN P.ProductLineID = 6 THEN W.DeliveryDate'
      #9#9'WHEN P.ProductLineID = 7 THEN CP.DeliveryDate'
      #9#9'WHEN P.ProductLineID = 8 THEN WD.DeliveryDate'
      #9#9'WHEN P.ProductLineID = 9 THEN D.DeliveryDate'
      #9' END AS DeliveryDate'
      ''
      'FROM'
      #9'(SELECT H.JobNum'
      #9#9',D.ProductID'
      #9#9',D.ProductLineID'
      #9#9',SUM(D.Amount) AS PaymentAmount'
      #9'FROM CustomerPayments D'
      #9#9'INNER JOIN CustomerPayment H ON H.ID = D.PaymentID'
      #9'WHERE H.JobNum = @JOBNUM'
      #9'GROUP BY H.JobNum'
      #9#9',D.ProductLineID'
      #9#9',D.ProductID) P'
      #9'LEFT OUTER JOIN ProductLine PL ON PL.ID = P.ProductLineID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9' P.ID AS ProductID'
      #9#9#9',P.JobNum'
      #9#9#9',P.Part'
      #9#9#9'--,P.Finalized_Sales_Amount AS FinalizedAmount'
      #9#9#9',P.Finalized_Sales_Amount_Gross AS FinalizedAmount'
      #9#9#9',S.CabinetJobStage AS ProductStage'
      #9#9#9',1 AS ProductLineID'
      #9#9#9',P.Customer_Expected_Delivery AS ScheduleDeliveryDate'
      #9#9#9',P.Planned_Install_Date AS ScheduleInstallCompleteDate'
      #9#9#9',P.Shipped AS DeliveryDate'
      #9#9'FROM  PCJobData P '
      
        #9#9#9'INNER JOIN vCabinetStagewithIdx S ON S.ID = P.ID ) C ON C.Pro' +
        'ductID = P.ProductID AND C.ProductLineID = P.ProductLineID'
      ''
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'P.ID AS ProductID'
      #9#9#9',JD.JobNum'
      #9#9#9',JD.Part'
      
        #9#9#9',(ISNULL(P.Finalized_Amount,0)-ISNULL(P.DiscountAmount,0)) AS' +
        ' FinalizedAmount'
      #9#9#9',S.ApplianceStage AS ProductStage'
      #9#9#9',2 AS ProductLineID'
      #9#9#9',JS.MaterialDeliveryDate AS ScheduleDeliveryDate'
      #9#9#9',JS.InstallCompleteDate AS ScheduleInstallCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS DeliveryDate'
      #9#9'FROM Appliance_Jobs P '
      #9#9#9'INNER JOIN vApplianceStage S ON S.ID = P.ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = P.JobID '
      
        #9#9#9'LEFT OUTER JOIN ProductJobSchedule JS ON JS.JobID = P.JobID A' +
        'ND JS.ProductLineID = 2) A ON A.ProductID = P.ProductID AND A.Pr' +
        'oductLineID = P.ProductLineID'
      ''
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'P.ID AS ProductID'
      #9#9#9',JD.JobNum'
      #9#9#9',JD.Part'
      
        #9#9#9',(ISNULL(P.Finalized_Amount,0)-ISNULL(P.DiscountAmount,0)) AS' +
        ' FinalizedAmount'
      #9#9#9',S.CounterTopStage AS ProductStage'
      #9#9#9',3 AS ProductLineID'
      #9#9#9',JS.MaterialDeliveryDate AS ScheduleDeliveryDate'
      #9#9#9',JS.InstallCompleteDate AS ScheduleInstallCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS DeliveryDate'
      #9#9'FROM CounterTop_Jobs P '
      #9#9#9'INNER JOIN vCounterTopStage S ON S.ID = P.ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = P.JobID '
      
        #9#9#9'LEFT OUTER JOIN ProductJobSchedule JS ON JS.JobID = P.JobID A' +
        'ND JS.ProductLineID = 3) S ON S.ProductID = P.ProductID AND S.Pr' +
        'oductLineID = P.ProductLineID'
      ''
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'P.ID AS ProductID'
      #9#9#9',JD.JobNum'
      #9#9#9',JD.Part'
      
        #9#9#9',(ISNULL(P.Finalized_Amount,0)-ISNULL(P.DiscountAmount,0)) AS' +
        ' FinalizedAmount'
      #9#9#9',S.TileStage AS ProductStage'
      #9#9#9',5 AS ProductLineID'
      #9#9#9',JS.MaterialDeliveryDate AS ScheduleDeliveryDate'
      #9#9#9',JS.InstallCompleteDate AS ScheduleInstallCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS DeliveryDate'
      #9#9'FROM Tile_Jobs P '
      #9#9#9'INNER JOIN vTileStage S ON S.ID = P.ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = P.JobID '
      
        #9#9#9'LEFT OUTER JOIN ProductJobSchedule JS ON JS.JobID = P.JobID A' +
        'ND JS.ProductLineID = 5) T ON T.ProductID = P.ProductID AND T.Pr' +
        'oductLineID = P.ProductLineID'
      ''
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'P.ID AS ProductID'
      #9#9#9',JD.JobNum'
      #9#9#9',JD.Part'
      
        #9#9#9',(ISNULL(P.Finalized_Amount,0)-ISNULL(P.DiscountAmount,0)) AS' +
        ' FinalizedAmount'
      #9#9#9',S.WoodStage AS ProductStage'
      #9#9#9',6 AS ProductLineID'
      #9#9#9',JS.MaterialDeliveryDate AS ScheduleDeliveryDate'
      #9#9#9',JS.InstallCompleteDate AS ScheduleInstallCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS DeliveryDate'
      #9#9'FROM Wood_Jobs P '
      #9#9#9'INNER JOIN vWoodStage S ON S.ID = P.ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = P.JobID '
      
        #9#9#9'LEFT OUTER JOIN ProductJobSchedule JS ON JS.JobID = P.JobID A' +
        'ND JS.ProductLineID = 6) W ON W.ProductID = P.ProductID AND W.Pr' +
        'oductLineID = P.ProductLineID'
      ''
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'P.ID AS ProductID'
      #9#9#9',JD.JobNum'
      #9#9#9',JD.Part'
      
        #9#9#9',(ISNULL(P.Finalized_Amount,0)-ISNULL(P.DiscountAmount,0)) AS' +
        ' FinalizedAmount'
      #9#9#9',S.CarpetStage AS ProductStage'
      #9#9#9',7 AS ProductLineID'
      #9#9#9',JS.MaterialDeliveryDate AS ScheduleDeliveryDate'
      #9#9#9',JS.InstallCompleteDate AS ScheduleInstallCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS DeliveryDate'
      #9#9'FROM Carpet_Jobs P '
      #9#9#9'INNER JOIN vCarpetStage S ON S.ID = P.ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = P.JobID '
      
        #9#9#9'LEFT OUTER JOIN ProductJobSchedule JS ON JS.JobID = P.JobID A' +
        'ND JS.ProductLineID = 7) CP ON CP.ProductID = P.ProductID AND CP' +
        '.ProductLineID = P.ProductLineID'
      ''
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'P.ID AS ProductID'
      #9#9#9',JD.JobNum'
      #9#9#9',JD.Part'
      
        #9#9#9',(ISNULL(P.Finalized_Amount,0)-ISNULL(P.DiscountAmount,0)) AS' +
        ' FinalizedAmount'
      #9#9#9',S.WindowStage AS ProductStage'
      #9#9#9',8 AS ProductLineID'
      #9#9#9',JS.MaterialDeliveryDate AS ScheduleDeliveryDate'
      #9#9#9',JS.InstallCompleteDate AS ScheduleInstallCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS DeliveryDate'
      #9#9'FROM Window_Jobs P '
      #9#9#9'INNER JOIN vWindowStage S ON S.ID = P.ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = P.JobID '
      
        #9#9#9'LEFT OUTER JOIN ProductJobSchedule JS ON JS.JobID = P.JobID A' +
        'ND JS.ProductLineID = 8) WD ON WD.ProductID = P.ProductID AND WD' +
        '.ProductLineID = P.ProductLineID '
      ''
      ''
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'P.ID AS ProductID'
      #9#9#9',JD.JobNum'
      #9#9#9',JD.Part'
      
        #9#9#9',(ISNULL(P.Finalized_Amount,0)-ISNULL(P.DiscountAmount,0)) AS' +
        ' FinalizedAmount'
      #9#9#9',S.DesignStage AS ProductStage'
      #9#9#9',9 AS ProductLineID'
      #9#9#9',JS.MaterialDeliveryDate AS ScheduleDeliveryDate'
      #9#9#9',JS.InstallCompleteDate AS ScheduleInstallCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS DeliveryDate'
      #9#9'FROM Design_Jobs P '
      #9#9#9'INNER JOIN vDesignStage S ON S.ID = P.ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = P.JobID '
      
        #9#9#9'LEFT OUTER JOIN ProductJobSchedule JS ON JS.JobID = P.JobID A' +
        'ND JS.ProductLineID = 9) D ON D.ProductID = P.ProductID AND D.Pr' +
        'oductLineID = P.ProductLineID ')
    Left = 192
    Top = 522
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsBreakdown: TDataSource
    DataSet = qryBreakdown
    Left = 192
    Top = 578
  end
end
