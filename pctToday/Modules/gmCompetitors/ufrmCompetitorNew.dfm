object frmCompetitorNew: TfrmCompetitorNew
  Left = 0
  Top = 0
  Caption = 'Add a New Competitor'
  ClientHeight = 312
  ClientWidth = 581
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
    Width = 581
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
      Images = dmCompetitors.ButtonImageList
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
  object pnlCompetitorInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 581
    Height = 271
    Align = alClient
    Buttons = []
    Caption = 'Competitor Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object GroupBox1: TGroupBox
      Left = 1
      Top = 24
      Width = 573
      Height = 240
      Align = alClient
      Caption = 'General Information'
      TabOrder = 0
      object Label2: TLabel
        Left = 19
        Top = 19
        Width = 80
        Height = 13
        Alignment = taRightJustify
        Caption = 'Competitor Type'
      end
      object Label1: TLabel
        Left = 24
        Top = 46
        Width = 75
        Height = 13
        Alignment = taRightJustify
        Caption = 'Company Name'
      end
      object Label3: TLabel
        Left = 58
        Top = 73
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = 'Street #'
      end
      object Label4: TLabel
        Left = 39
        Top = 100
        Width = 60
        Height = 13
        Alignment = taRightJustify
        Caption = 'Street Name'
      end
      object Label5: TLabel
        Left = 80
        Top = 127
        Width = 19
        Height = 13
        Alignment = taRightJustify
        Caption = 'City'
      end
      object Label6: TLabel
        Left = 263
        Top = 127
        Width = 26
        Height = 13
        Alignment = taRightJustify
        Caption = 'State'
      end
      object Label7: TLabel
        Left = 60
        Top = 154
        Width = 39
        Height = 13
        Alignment = taRightJustify
        Caption = 'Website'
      end
      object Label8: TLabel
        Left = 69
        Top = 181
        Width = 30
        Height = 13
        Alignment = taRightJustify
        Caption = 'Phone'
      end
      object Label9: TLabel
        Left = 32
        Top = 208
        Width = 67
        Height = 13
        Alignment = taRightJustify
        Caption = 'Owners Name'
      end
      object Label10: TLabel
        Left = 416
        Top = 181
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged By'
      end
      object Label11: TLabel
        Left = 405
        Top = 208
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged Date'
      end
      object edtCompanyName: TcxDBTextEdit
        Left = 105
        Top = 43
        DataBinding.DataField = 'CompanyName'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        Width = 230
      end
      object edtStreetNumber: TcxDBTextEdit
        Left = 105
        Top = 70
        DataBinding.DataField = 'Street_Number'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Width = 230
      end
      object edtAddress: TcxDBTextEdit
        Left = 105
        Top = 97
        DataBinding.DataField = 'Address'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 230
      end
      object cbCity: TcxDBLookupComboBox
        Left = 105
        Top = 124
        DataBinding.DataField = 'City'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'City'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsCities
        TabOrder = 4
        Width = 145
      end
      object edtState: TcxDBTextEdit
        Left = 295
        Top = 124
        DataBinding.DataField = 'State'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        TabOrder = 5
        Width = 40
      end
      object cxDBHyperLinkEdit1: TcxDBHyperLinkEdit
        Left = 105
        Top = 151
        DataBinding.DataField = 'WebSiteURL'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        TabOrder = 6
        Width = 230
      end
      object edOfficePhone: TcxDBMaskEdit
        Left = 105
        Top = 178
        DataBinding.DataField = 'PhoneNumber'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '(\(\d\d\d\))? \d(\d\d?)? - \d\d\d - \d\d\d\d'
        Properties.MaxLength = 0
        Properties.ValidateOnEnter = False
        TabOrder = 7
        Width = 136
      end
      object edtOwnerName: TcxDBTextEdit
        Left = 105
        Top = 205
        DataBinding.DataField = 'OwnerName'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        TabOrder = 8
        Width = 230
      end
      object edtLoggedBy: TcxDBTextEdit
        Left = 472
        Top = 178
        DataBinding.DataField = 'LoggedBy'
        DataBinding.DataSource = dsCompetitor
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 90
      end
      object edtLoggedDate: TcxDBDateEdit
        Left = 472
        Top = 205
        DataBinding.DataField = 'LoggedDate'
        DataBinding.DataSource = dsCompetitor
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 90
      end
      object cbProductLine: TcxDBComboBox
        Left = 105
        Top = 16
        DataBinding.DataField = 'ProductLine'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Cabinets'
          'Appliance'
          'Solid Surface'
          'Flooring'
          'Design Service'
          'Window Covering')
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 136
      end
    end
  end
  object ActionList1: TActionList
    Images = dmCompetitors.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 40
    Top = 56
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changed'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Caption = 'New Competitor'
      Hint = 'Add a New Competitor'
      ImageIndex = 6
      OnExecute = acNewExecute
    end
  end
  object datCompetitor: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    AfterPost = datCompetitorAfterPost
    OnNewRecord = datCompetitorNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM Competitors.dbo.Competitors'#13#10'WHERE ID = :Competit' +
      'orID'
    Parameters = <
      item
        Name = 'CompetitorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 40
    Top = 112
  end
  object dsCompetitor: TDataSource
    DataSet = datCompetitor
    Left = 40
    Top = 160
  end
  object qryCities: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT ID, City'#13#10'FROM mpcs.dbo.Cities'#13#10'ORDER By City'
    Parameters = <>
    Left = 376
    Top = 134
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 376
    Top = 166
  end
end
