object frmJobRoomTasks: TfrmJobRoomTasks
  Left = 0
  Top = 0
  Caption = 'Install Room Tasks'
  ClientHeight = 710
  ClientWidth = 1110
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1110
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1106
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
      Images = dmInstallTaskTracking.ButtonImageList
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
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 376
    Top = 424
    Width = 185
    Height = 41
    Buttons = []
    Caption = ''
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 1
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 752
    Top = 424
    Width = 185
    Height = 41
    Buttons = []
    Caption = ''
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 2
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1110
    Height = 304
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
    TabOrder = 3
    ExplicitWidth = 1106
    object lblcity: TLabel
      Left = 353
      Top = 79
      Width = 21
      Height = 15
      Alignment = taRightJustify
      Caption = 'City'
    end
    object lblstate: TLabel
      Left = 348
      Top = 103
      Width = 26
      Height = 15
      Alignment = taRightJustify
      Caption = 'State'
    end
    object lblzip: TLabel
      Left = 507
      Top = 106
      Width = 17
      Height = 15
      Alignment = taRightJustify
      Caption = 'Zip'
    end
    object lblcontractor: TLabel
      Left = 21
      Top = 52
      Width = 57
      Height = 15
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label2: TLabel
      Left = 6
      Top = 79
      Width = 72
      Height = 15
      Alignment = taRightJustify
      Caption = 'Project Name'
    end
    object Label1: TLabel
      Left = 334
      Top = 25
      Width = 40
      Height = 15
      Alignment = taRightJustify
      Caption = 'Street #'
    end
    object Label3: TLabel
      Left = 309
      Top = 52
      Width = 65
      Height = 15
      Alignment = taRightJustify
      Caption = 'Street Name'
    end
    object Label4: TLabel
      Left = 652
      Top = 25
      Width = 104
      Height = 15
      Alignment = taRightJustify
      Caption = 'Delivery Comments'
    end
    object Label5: TLabel
      Left = 25
      Top = 106
      Width = 53
      Height = 15
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label6: TLabel
      Left = 2
      Top = 135
      Width = 76
      Height = 15
      Alignment = taRightJustify
      Caption = 'Cab. Sales Rep'
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 380
      Top = 76
      DataBinding.DataField = 'Job_Location'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edState: TcxDBTextEdit
      Left = 380
      Top = 103
      DataBinding.DataField = 'State'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 35
    end
    object edZip: TcxDBTextEdit
      Left = 530
      Top = 103
      DataBinding.DataField = 'Zip'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 50
    end
    object edContractor: TcxDBTextEdit
      Left = 84
      Top = 49
      DataBinding.DataField = 'ContractorName'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
    object edtStreetNum: TcxDBTextEdit
      Left = 380
      Top = 22
      DataBinding.DataField = 'Street_Num'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 61
    end
    object edtStreetName: TcxDBTextEdit
      Left = 380
      Top = 49
      DataBinding.DataField = 'Street_Name'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 200
    end
    object mDeliveryNotes: TcxDBMemo
      Left = 749
      Top = 44
      DataBinding.DataField = 'DeliveryNotes'
      Properties.ScrollBars = ssVertical
      TabOrder = 6
      Height = 110
      Width = 340
    end
    object edtJobName: TcxDBTextEdit
      Left = 84
      Top = 103
      DataBinding.DataField = 'Job_Name'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
    object edtProjectID: TcxDBLookupComboBox
      Left = 84
      Top = 76
      DataBinding.DataField = 'ProjectID'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProjectName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 200
    end
    object GroupBox1: TGroupBox
      Left = 354
      Top = 204
      Width = 402
      Height = 45
      Caption = 'Cabinet Delivery Date'
      TabOrder = 9
      object Label7: TLabel
        Left = 10
        Top = 18
        Width = 61
        Height = 15
        Alignment = taCenter
        Caption = 'Committed'
        WordWrap = True
      end
      object Label68: TLabel
        Left = 168
        Top = 18
        Width = 48
        Height = 15
        Alignment = taCenter
        Caption = 'Expected'
        WordWrap = True
      end
      object edtCommitted_Delivery_Date: TcxDBDateEdit
        Left = 78
        Top = 15
        DataBinding.DataField = 'Committed_Delivery_Date'
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 85
      end
      object edtCustomerExpectedDelivery: TcxDBDateEdit
        Left = 219
        Top = 15
        DataBinding.DataField = 'Customer_Expected_Delivery'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 1
        Width = 85
      end
    end
    object btnCalendarView: TButton
      Left = 1128
      Top = 59
      Width = 75
      Height = 55
      ImageIndex = 0
      TabOrder = 10
      Visible = False
    end
    object Button1: TButton
      Left = 1288
      Top = 59
      Width = 75
      Height = 55
      ImageIndex = 0
      TabOrder = 11
      Visible = False
    end
    object edtSalesInitial: TcxDBTextEdit
      Left = 84
      Top = 132
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 200
    end
    object cxLabel1: TcxLabel
      Left = 46
      Top = 23
      Caption = 'Job #'
    end
    object cxLabel2: TcxLabel
      Left = 189
      Top = 21
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 214
    end
    object edtJobNum: TcxDBTextEdit
      Left = 84
      Top = 20
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 77
    end
    object edtPart: TcxDBTextEdit
      Left = 220
      Top = 20
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 64
    end
  end
  object alDB: TActionList
    Images = dmInstallTaskTracking.ButtonImageList
    Left = 200
    Top = 256
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
    end
  end
  object qryJobInfo: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Initial'
      #9',JD.Job_Name'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.ProjectID'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.SuitePOBox'
      #9',JD.Job_Location'
      #9',CTL.State'
      #9',CTL.Zip'
      #9',JD.ContractorID'
      #9',JD.pd_Plan'
      #9',C.Name AS ContractorName'
      #9',JD.JobStatus'
      #9',JD.Committed_Delivery_Date'
      #9',JD.Customer_Expected_Delivery'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',PP.ProjectName'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      'WHERE JD.ID = :JobID')
    Left = 246
    Top = 257
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 402563
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 282
    Top = 249
  end
end
