inherited frmEmailManager: TfrmEmailManager
  Left = 2104
  Top = 53
  Caption = 'Form'
  ClientHeight = 611
  ClientWidth = 1229
  Position = poOwnerFormCenter
  ExplicitWidth = 1247
  ExplicitHeight = 652
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter [0]
    Left = 869
    Top = 41
    Height = 551
    Align = alRight
    ExplicitLeft = 680
    ExplicitTop = 440
    ExplicitHeight = 100
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 592
    Width = 1229
    ExplicitTop = 592
    ExplicitWidth = 1229
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1229
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 152
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmEmailManager.ButtonImageList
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [3]
    Left = 0
    Top = 41
    Width = 869
    Height = 551
    Align = alClient
    Buttons = []
    Caption = 'Email'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdEmail: TcxGrid
      Left = 1
      Top = 24
      Width = 861
      Height = 520
      Align = alClient
      TabOrder = 0
      object tvEmail: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsEmail
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmailManager.styOddRow
        object tvEmailID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvEmailEmailName: TcxGridDBColumn
          Caption = 'Email Name'
          DataBinding.FieldName = 'EmailName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 152
        end
        object tvEmailDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 257
        end
        object tvEmailFormName: TcxGridDBColumn
          DataBinding.FieldName = 'FormName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 179
        end
        object tvEmailRecipientCount: TcxGridDBColumn
          Caption = 'Recipient Count'
          DataBinding.FieldName = 'RecipientCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
        object tvEmailContent: TcxGridDBColumn
          Caption = 'Content'
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'View'
              Default = True
              Kind = bkText
            end>
          Properties.OnButtonClick = tvEmailContentPropertiesButtonClick
        end
      end
      object lvEmail: TcxGridLevel
        GridView = tvEmail
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [4]
    Left = 872
    Top = 41
    Width = 357
    Height = 551
    Align = alRight
    Buttons = []
    Caption = 'Recipients'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdRecipients: TcxGrid
      Left = 1
      Top = 24
      Width = 349
      Height = 520
      Align = alClient
      TabOrder = 0
      object tvRecipients: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsRecipients
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvRecipientsRecipient
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new recipient'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmailManager.styOddRow
        object tvRecipientsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvRecipientsEmailName: TcxGridDBColumn
          Caption = 'Email Name'
          DataBinding.FieldName = 'EmailName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvRecipientsFormName: TcxGridDBColumn
          DataBinding.FieldName = 'FormName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvRecipientsRecipient: TcxGridDBColumn
          DataBinding.FieldName = 'Recipient'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'Email'
          Properties.ListColumns = <
            item
              FieldName = 'Email'
            end>
          Properties.ListSource = dsUsers
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
      end
      object lvRecipients: TcxGridLevel
        GridView = tvRecipients
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 76
    Top = 232
  end
  object alDB: TActionList
    Images = dmEmailManager.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 152
    Top = 64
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
  object datEmail: TADODataSet
    Connection = dmEmailManager.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT E.*'#13#10#9',(SELECT COUNT(*) FROM pctEmailRecipients R WHERE R' +
      '.EmailName = E.EMailName AND R.FormName = E.FormName) AS Recipie' +
      'ntCount'#13#10'FROM pctEMails E'
    Parameters = <>
    Left = 152
    Top = 136
  end
  object dsEmail: TDataSource
    DataSet = datEmail
    Left = 152
    Top = 192
  end
  object datRecipients: TADODataSet
    Connection = dmEmailManager.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT *'#13#10'FROM pctEmailRecipients'#13#10'WHERE EmailName = :EmailName ' +
      'AND FormName = :FormName'
    Parameters = <
      item
        Name = 'EmailName'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 'WOPayment'
      end
      item
        Name = 'FormName'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 'frmWorkorderPay'
      end>
    Left = 952
    Top = 208
  end
  object dsRecipients: TDataSource
    DataSet = cdsRecipients
    Left = 952
    Top = 384
  end
  object qryUsers: TADODataSet
    Connection = dmEmailManager.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT UserID, Email'#13#10'FROM gasBinder.dbo.Users'#13#10'ORDER BY Email'
    Parameters = <>
    Left = 863
    Top = 432
  end
  object dsUsers: TDataSource
    DataSet = qryUsers
    Left = 863
    Top = 480
  end
  object dspRecipients: TDataSetProvider
    DataSet = datRecipients
    Left = 952
    Top = 265
  end
  object cdsRecipients: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'EmailName;FormName'
    MasterFields = 'EmailName;FormName'
    MasterSource = dsEmail
    PacketRecords = 0
    Params = <>
    ProviderName = 'dspRecipients'
    OnNewRecord = cdsRecipientsNewRecord
    Left = 952
    Top = 321
  end
end
