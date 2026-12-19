object frmRFAEmailRecipientsDEF: TfrmRFAEmailRecipientsDEF
  Left = 2104
  Top = 53
  Caption = 'RFA Email Recipients'
  ClientHeight = 377
  ClientWidth = 831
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 831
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
      Images = dmRFAEmailRecipients.ButtonImageList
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
  object pnlRFAEmailRecipients: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 831
    Height = 336
    Align = alClient
    Buttons = []
    Caption = 'RFA Email Recipients'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdEmails: TcxGrid
      Left = 1
      Top = 24
      Width = 823
      Height = 305
      Align = alClient
      TabOrder = 0
      object tvEmails: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvEmailsEditing
        DataController.DataSource = dsRFAEmailRecipients
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvEmailsSalesRep
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Recipient'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmRFAEmailRecipients.styOddRow
        object tvEmailsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvEmailsSalesRep: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'SalesRep'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'SalesRep'
          Properties.ListColumns = <
            item
              FieldName = 'SalesRep'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSalesReps
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 118
        end
        object tvEmailsSalesRepName: TcxGridDBColumn
          Caption = 'Sales Rep Name'
          DataBinding.FieldName = 'SalesRepName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvEmailsUserID: TcxGridDBColumn
          Caption = 'User'
          DataBinding.FieldName = 'UserID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsUsers
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvEmailsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvEmailsIsCustomerService: TcxGridDBColumn
          Caption = 'Is Customer Service'
          DataBinding.FieldName = 'IsCustomerService'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end
            item
            end>
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvEmails: TcxGridLevel
        GridView = tvEmails
      end
    end
  end
  object alDB: TActionList
    Images = dmRFAEmailRecipients.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 72
    Top = 176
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
  object dsRFAEmailRecipients: TDataSource
    DataSet = datRFAEmailRecipients
    Left = 200
    Top = 224
  end
  object datRFAEmailRecipients: TFDQuery
    Active = True
    Connection = dmRFAEmailRecipients.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM RFAEmailRecipients'
      'WHERE SalesRep = :SalesRep')
    Left = 200
    Top = 169
    ParamData = <
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = 'JJ'
      end>
    object datRFAEmailRecipientsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datRFAEmailRecipientsSalesRep: TStringField
      FieldName = 'SalesRep'
      Origin = 'SalesRep'
      Size = 10
    end
    object datRFAEmailRecipientsUserID: TStringField
      FieldName = 'UserID'
      Origin = 'UserID'
      Size = 50
    end
    object datRFAEmailRecipientsEmail: TStringField
      DisplayWidth = 150
      FieldKind = fkLookup
      FieldName = 'Email'
      LookupDataSet = qryUsers
      LookupKeyFields = 'UserID'
      LookupResultField = 'Email'
      KeyFields = 'UserID'
      Size = 150
      Lookup = True
    end
    object datRFAEmailRecipientsSalesRepName: TStringField
      FieldKind = fkLookup
      FieldName = 'SalesRepName'
      LookupDataSet = qrySalesReps
      LookupKeyFields = 'SalesRep'
      LookupResultField = 'Name'
      KeyFields = 'SalesRep'
      Lookup = True
    end
    object datRFAEmailRecipientsIsCustomerService: TBooleanField
      FieldName = 'IsCustomerService'
      Origin = 'IsCustomerService'
    end
  end
  object qrySalesReps: TFDQuery
    Active = True
    Connection = dmRFAEmailRecipients.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SalesRep, Name, UserID, Active'
      'FROM SalesReps'
      'ORDER BY Name')
    Left = 368
    Top = 129
  end
  object qryUsers: TFDQuery
    Active = True
    Connection = dmRFAEmailRecipients.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID, FullName, Email, Status'
      'FROM gasBinder.dbo.Users'
      'ORDER BY FullName')
    Left = 368
    Top = 185
  end
  object dsSalesReps: TDataSource
    DataSet = qrySalesReps
    Left = 400
    Top = 128
  end
  object dsUsers: TDataSource
    DataSet = qryUsers
    Left = 400
    Top = 184
  end
end
