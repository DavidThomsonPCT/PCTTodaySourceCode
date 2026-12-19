object frmSuggestDEF: TfrmSuggestDEF
  Left = 1023
  Top = 199
  Caption = 'Employee Suggestion Data Entry Form'
  ClientHeight = 382
  ClientWidth = 543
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
  object pnlEmployee: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 543
    Height = 343
    Align = alClient
    Buttons = []
    Caption = 'Request Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 1
    object Label2: TLabel
      Left = 25
      Top = 30
      Width = 66
      Height = 13
      Caption = 'Suggested By'
    end
    object Label5: TLabel
      Left = 262
      Top = 30
      Width = 77
      Height = 13
      Caption = 'Suggested Date'
    end
    object Label6: TLabel
      Left = 38
      Top = 84
      Width = 53
      Height = 13
      Caption = 'Suggestion'
    end
    object Label1: TLabel
      Left = 46
      Top = 57
      Width = 45
      Height = 13
      Caption = 'Category'
    end
    object Label7: TLabel
      Left = 270
      Top = 152
      Width = 73
      Height = 13
      Caption = 'Reviewed Date'
    end
    object Label3: TLabel
      Left = 33
      Top = 152
      Width = 58
      Height = 13
      Caption = 'Assigned To'
    end
    object Label4: TLabel
      Left = 29
      Top = 179
      Width = 62
      Height = 13
      Caption = 'Approved By'
    end
    object Label8: TLabel
      Left = 266
      Top = 179
      Width = 73
      Height = 13
      Caption = 'Approved Date'
    end
    object Label9: TLabel
      Left = 25
      Top = 274
      Width = 66
      Height = 13
      Caption = 'Completed By'
    end
    object Label10: TLabel
      Left = 262
      Top = 274
      Width = 77
      Height = 13
      Caption = 'Completed Date'
    end
    object Label11: TLabel
      Left = 30
      Top = 301
      Width = 61
      Height = 13
      Caption = 'Cancelled By'
    end
    object Label12: TLabel
      Left = 267
      Top = 301
      Width = 72
      Height = 13
      Caption = 'Cancelled Date'
    end
    object Label13: TLabel
      Left = 63
      Top = 206
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Notes'
      WordWrap = True
    end
    object cbSuggestedDate: TcxDBDateEdit
      Left = 345
      Top = 27
      DataBinding.DataField = 'LogInDate'
      DataBinding.DataSource = dsSuggest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object memComments: TcxDBMemo
      Left = 97
      Top = 81
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsSuggest
      Enabled = False
      Properties.ScrollBars = ssVertical
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Height = 62
      Width = 369
    end
    object edCategory: TcxDBTextEdit
      Left = 97
      Top = 54
      DataBinding.DataField = 'MainCategory'
      DataBinding.DataSource = dsSuggest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 145
    end
    object cbReviewedDate: TcxDBDateEdit
      Left = 345
      Top = 149
      DataBinding.DataField = 'AssignedDate'
      DataBinding.DataSource = dsSuggest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 121
    end
    object cbImpDate: TcxDBDateEdit
      Left = 345
      Top = 176
      DataBinding.DataField = 'ImplementDate'
      DataBinding.DataSource = dsSuggest
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      Properties.OnEditValueChanged = cbImpDatePropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 121
    end
    object cbCompletedDate: TcxDBDateEdit
      Left = 345
      Top = 271
      DataBinding.DataField = 'CompleteDate'
      DataBinding.DataSource = dsSuggest
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      Properties.OnEditValueChanged = cbCompletedDatePropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 121
    end
    object cbCancelBy: TcxDBComboBox
      Left = 97
      Top = 298
      DataBinding.DataField = 'CancelBy'
      DataBinding.DataSource = dsSuggest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 121
    end
    object cbCancelDate: TcxDBDateEdit
      Left = 345
      Top = 298
      DataBinding.DataField = 'CancelDate'
      DataBinding.DataSource = dsSuggest
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = cbCancelDatePropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 121
    end
    object cbAssignedTo: TcxDBLookupComboBox
      Left = 97
      Top = 149
      DataBinding.DataField = 'AssignedTo'
      DataBinding.DataSource = dsSuggest
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'UserID'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsAssignedTo
      Properties.OnEditValueChanged = cbAssignedToPropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 121
    end
    object memImplement: TcxDBMemo
      Left = 97
      Top = 203
      DataBinding.DataField = 'ImplementNotes'
      DataBinding.DataSource = dsSuggest
      Properties.ScrollBars = ssVertical
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Height = 62
      Width = 369
    end
    object edtImplementBy: TcxDBTextEdit
      Left = 97
      Top = 176
      DataBinding.DataField = 'ImplementBy'
      DataBinding.DataSource = dsSuggest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 121
    end
    object edtCompleteBy: TcxDBTextEdit
      Left = 97
      Top = 271
      DataBinding.DataField = 'CompleteBy'
      DataBinding.DataSource = dsSuggest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 121
    end
    object edtEmployeeID: TcxDBLookupComboBox
      Left = 97
      Top = 27
      DataBinding.DataField = 'EmployeeID'
      DataBinding.DataSource = dsSuggest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsEmployee
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 145
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 543
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmSuggest.imgList
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Action = acCancel
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnGoldenKey: TToolButton
      Left = 94
      Top = 0
      Caption = 'btnGoldenKey'
      Enabled = False
      ImageIndex = 17
      Style = tbsCheck
      OnClick = btnGoldenKeyClick
    end
    object ToolButton3: TToolButton
      Left = 133
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 2
      Style = tbsSeparator
    end
  end
  object ActionList1: TActionList
    Images = dmSuggest.imgList
    OnUpdate = ActionList1Update
    Left = 264
    Top = 119
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datSuggest: TADODataSet
    Connection = dmSuggest.dbMPCS
    CursorType = ctStatic
    AfterOpen = datSuggestAfterOpen
    AfterPost = datSuggestAfterPost
    CommandText = 'SELECT *'#13#10'FROM Changelog_Performance'#13#10'WHERE ID = :SuggestID'
    Parameters = <
      item
        Name = 'SuggestID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 143370000c
      end>
    Left = 248
    Top = 247
  end
  object dsSuggest: TDataSource
    DataSet = datSuggest
    Left = 280
    Top = 247
  end
  object qryAssignedTo: TADODataSet
    Connection = dmSuggest.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT U.UserID'#13#10'FROM Training_Employees E'#13#10#9'INNER JOIN gasBinde' +
      'r.dbo.Users U ON U.BadgeNumber = E.BadgeNumber'#13#10'WHERE E.Position' +
      ' like '#39'Manager'#39' '#13#10#9'AND E.ContactName <> '#39'Paul'#39#13#10#9'AND E.TermDate ' +
      'IS NULL'#13#10'ORDER BY E.ContactName'
    Parameters = <>
    Left = 360
    Top = 103
  end
  object dsAssignedTo: TDataSource
    DataSet = qryAssignedTo
    Left = 392
    Top = 103
  end
  object qryIsAdmin: TADODataSet
    Connection = dmSuggest.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT UserID, AllowSuggest '#13#10'FROM gasBinder.dbo.Users WHERE Use' +
      'rID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 224
    Top = 119
  end
  object qryEmployee: TADODataSet
    Connection = dmSuggest.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',FullName'#13#10#9',SubDept'#13#10#9',Position'#13#10#9',ContactName'#13#10#9',L' +
      'egalLastName'#13#10#9',EmployeeBadgeNum'#13#10'FROM Training_Employees'#13#10
    Parameters = <>
    Left = 360
    Top = 247
  end
  object dsEmployee: TDataSource
    DataSet = qryEmployee
    Left = 392
    Top = 247
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmSuggest.dbMPCS
    ProcedureName = 'spSendSQLEmail;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
      end
      item
        Name = '@USER'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
      end
      item
        Name = '@SUBJECT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
      end
      item
        Name = '@HTMLBODY'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
      end
      item
        Name = '@ATTACHMENT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
      end>
    Left = 272
    Top = 8
  end
  object qryEmailTo: TADODataSet
    Connection = dmSuggest.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT Email'#13#10'FROM gasBinder.dbo.Users'#13#10'WHERE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 488
    Top = 95
  end
end
