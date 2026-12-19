object frmMeetingInfo: TfrmMeetingInfo
  Left = 0
  Top = 0
  Caption = 'Meeting Info'
  ClientHeight = 389
  ClientWidth = 464
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 464
    Height = 44
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 462
      Height = 39
      ButtonHeight = 41
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmShowroomMeeting.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Action = acSave
        ImageIndex = 11
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
        ImageIndex = 12
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnSendInvites: TToolButton
        Left = 94
        Top = 0
        Hint = 'Send Invites'
        Caption = 'Send Invites'
        Enabled = False
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 20
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 141
        Top = 0
        Caption = 'Admin'
        ImageIndex = 18
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 44
    Width = 464
    Height = 345
    Align = alClient
    TabOrder = 1
    Properties.ActivePage = tsCancel
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 345
    ClientRectRight = 464
    ClientRectTop = 24
    object tsCancel: TcxTabSheet
      Caption = 'Cancel'
      ImageIndex = 0
      object pnlCancelInfo: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 464
        Height = 321
        Align = alClient
        Buttons = []
        Caption = 'Cancel Info'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = False
        TabOrder = 0
        object Label3: TLabel
          Left = 12
          Top = 36
          Width = 65
          Height = 13
          Caption = 'Cancelled By:'
          FocusControl = edtCancelledBy
        end
        object Label4: TLabel
          Left = 27
          Top = 70
          Width = 49
          Height = 26
          Alignment = taRightJustify
          Caption = 'Cancelled Reason:'
          WordWrap = True
        end
        object Label2: TLabel
          Left = 224
          Top = 36
          Width = 27
          Height = 13
          Caption = 'Date:'
          FocusControl = edtCancelledDate
        end
        object edtCancelledBy: TcxDBTextEdit
          Left = 83
          Top = 33
          DataBinding.DataField = 'CancelledBy'
          DataBinding.DataSource = dsCancelMeeting
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 121
        end
        object edtCancelledDate: TcxDBDateEdit
          Left = 257
          Top = 33
          DataBinding.DataField = 'CancelledDate'
          DataBinding.DataSource = dsCancelMeeting
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 121
        end
        object mCancelledReason: TcxDBMemo
          Left = 83
          Top = 67
          DataBinding.DataField = 'CancelledReason'
          DataBinding.DataSource = dsCancelMeeting
          TabOrder = 2
          Height = 134
          Width = 295
        end
        object btnUncancel: TButton
          Left = 80
          Top = 240
          Width = 298
          Height = 25
          Caption = 'Re-instate Meeting'
          TabOrder = 3
          OnClick = btnUncancelClick
        end
      end
    end
    object tsInfo: TcxTabSheet
      Caption = 'Info'
      ImageIndex = 1
      object pnlMeetingInfo: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 464
        Height = 321
        Align = alClient
        Buttons = []
        Caption = 'Meeting Info'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = False
        TabOrder = 0
        object Label1: TLabel
          Left = 67
          Top = 31
          Width = 29
          Height = 13
          Caption = 'Job#:'
        end
        object Label5: TLabel
          Left = 279
          Top = 31
          Width = 24
          Height = 13
          Caption = 'Part:'
          FocusControl = edtPart
        end
        object Label6: TLabel
          Left = 43
          Top = 52
          Width = 51
          Height = 13
          Caption = 'Job Name:'
          FocusControl = cxDBTextEdit2
        end
        object Label7: TLabel
          Left = 32
          Top = 74
          Width = 64
          Height = 13
          Caption = 'Job Location:'
          FocusControl = edtJobLocation
        end
        object Label8: TLabel
          Left = 10
          Top = 96
          Width = 86
          Height = 13
          Caption = 'Contractor Name:'
          FocusControl = edtContractorName
        end
        object Label14: TLabel
          Left = 42
          Top = 211
          Width = 54
          Height = 13
          Caption = 'Attendees:'
          FocusControl = mAttendees
        end
        object Label9: TLabel
          Left = 18
          Top = 130
          Width = 78
          Height = 13
          Caption = 'Logged In Date:'
          FocusControl = edtLogginDate
        end
        object Label10: TLabel
          Left = 253
          Top = 130
          Width = 16
          Height = 13
          Caption = 'By:'
          FocusControl = edtLoggedInBy
        end
        object Label11: TLabel
          Left = 31
          Top = 157
          Width = 65
          Height = 13
          Caption = 'Appointment:'
          FocusControl = edtAppointmentDate
        end
        object Label12: TLabel
          Left = 27
          Top = 184
          Width = 69
          Height = 13
          Caption = 'Meeting Type:'
          FocusControl = edtMeetingtype
        end
        object Label13: TLabel
          Left = 223
          Top = 184
          Width = 44
          Height = 13
          Caption = 'Location:'
          FocusControl = edtMeetingLocation
        end
        object Bevel1: TBevel
          Left = 4
          Top = 118
          Width = 441
          Height = 4
        end
        object edtJobNum: TcxDBTextEdit
          Left = 102
          Top = 28
          DataBinding.DataField = 'JobNum'
          DataBinding.DataSource = dsMeetingInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 100
        end
        object edtPart: TcxDBTextEdit
          Left = 309
          Top = 28
          DataBinding.DataField = 'Part'
          DataBinding.DataSource = dsMeetingInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 63
        end
        object cxDBTextEdit2: TcxDBTextEdit
          Left = 102
          Top = 49
          DataBinding.DataField = 'Job_Name'
          DataBinding.DataSource = dsMeetingInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 270
        end
        object edtJobLocation: TcxDBTextEdit
          Left = 102
          Top = 71
          DataBinding.DataField = 'Job_Location'
          DataBinding.DataSource = dsMeetingInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 270
        end
        object edtContractorName: TcxDBTextEdit
          Left = 102
          Top = 93
          DataBinding.DataField = 'ContractorName'
          DataBinding.DataSource = dsMeetingInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 270
        end
        object mAttendees: TcxDBMemo
          Left = 102
          Top = 208
          DataBinding.DataField = 'Attendees'
          DataBinding.DataSource = dsMeetingInfo
          Enabled = False
          Properties.Alignment = taLeftJustify
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Height = 89
          Width = 270
        end
        object edtLogginDate: TcxDBDateEdit
          Left = 102
          Top = 127
          DataBinding.DataField = 'LoggedIn_Date'
          DataBinding.DataSource = dsMeetingInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 100
        end
        object edtLoggedInBy: TcxDBTextEdit
          Left = 275
          Top = 127
          DataBinding.DataField = 'LoggedIn_By'
          DataBinding.DataSource = dsMeetingInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 100
        end
        object edtAppointmentDate: TcxDBDateEdit
          Left = 102
          Top = 154
          DataBinding.DataField = 'Appointment_Start'
          DataBinding.DataSource = dsMeetingInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          StyleDisabled.TextColor = clWindowText
          TabOrder = 8
          Width = 100
        end
        object edtMeetingtype: TcxDBTextEdit
          Left = 102
          Top = 181
          DataBinding.DataField = 'Meeting_Type'
          DataBinding.DataSource = dsMeetingInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 9
          Width = 100
        end
        object edtMeetingLocation: TcxDBTextEdit
          Left = 273
          Top = 181
          DataBinding.DataField = 'Location'
          DataBinding.DataSource = dsMeetingInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 10
          Width = 100
        end
        object cxDBTimeEdit1: TcxDBTimeEdit
          Left = 201
          Top = 154
          DataBinding.DataField = 'Appointment_Start'
          DataBinding.DataSource = dsMeetingInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.TimeFormat = tfHourMin
          Properties.Use24HourFormat = False
          StyleDisabled.TextColor = clWindowText
          TabOrder = 11
          Width = 74
        end
      end
    end
  end
  object dsMeetingInfo: TDataSource
    DataSet = qryMeetingInfo
    Left = 320
    Top = 223
  end
  object alDB: TActionList
    Images = dmShowroomMeeting.imgList
    OnUpdate = alDBUpdate
    Left = 268
    Top = 164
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
  object dsCancelMeeting: TDataSource
    DataSet = datCancelMeeting
    Left = 64
    Top = 232
  end
  object datCancelMeeting: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    SQL.Strings = (
      'SELECT '
      #9' ShowroomMeetingID'
      #9',CancelledDate'
      #9',CancelledBy'
      #9',CancelledReason'
      'FROM ShowroomMeeting'
      'WHERE ShowroomMeetingID = :ShowroomMeetingID')
    Left = 64
    Top = 196
    ParamData = <
      item
        Name = 'SHOWROOMMEETINGID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryMeetingInfo: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    SQL.Strings = (
      'SELECT '
      #9' SM.ShowroomMeetingID'
      #9',SM.JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',C.Name AS ContractorName'
      #9',SM.LoggedIn_Date'
      #9',SM.LoggedIn_By'
      #9',SM.Appointment_Start'
      #9',SM.Appointment_End'
      #9',SM.Meeting_Type'
      #9',SM.Location'
      #9',SM.Comments'
      
        #9',(SELECT COUNT(*) AS AttendeeCount FROM MeetingAttendees MA WHE' +
        'RE MA.ShowroomMeetingID = SM.ShowroomMeetingID) AS AttendeeCount'
      
        #9',(SELECT ISNULL(FullName,'#39#39')+CHAR(10) FROM MeetingAttendees MA ' +
        'WHERE MA.ShowroomMeetingID = SM.ShowroomMeetingID  GROUP BY ISNU' +
        'LL(FullName,'#39#39') FOR XML PATH('#39#39')) AS Attendees'
      'FROM ShowroomMeeting SM'
      #9'INNER JOIN PCJobData JD ON JD.ID = SM.JobID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE SM.ShowroomMeetingID = :ShowroomMeetingID')
    Left = 288
    Top = 223
    ParamData = <
      item
        Name = 'SHOWROOMMEETINGID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
