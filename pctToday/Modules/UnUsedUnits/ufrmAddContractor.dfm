inherited frmAddContractor: TfrmAddContractor
  Left = 866
  Top = 510
  Caption = 'New Contractor Request Form'
  ClientHeight = 212
  ClientWidth = 802
  ExplicitWidth = 820
  ExplicitHeight = 252
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 193
    Width = 802
    ExplicitTop = 193
    ExplicitWidth = 802
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 802
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmPctToday.imgLstButtonGlyphs
    ParentColor = False
    TabOrder = 1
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
      Caption = 'btnPost'
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 10
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object pnlAddContractor: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 802
    Height = 154
    Align = alClient
    Buttons = []
    Caption = 'Contractor Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    object lblContactFirstName: TLabel
      Left = 8
      Top = 38
      Width = 75
      Height = 13
      Caption = 'Company Name'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 51
      Top = 65
      Width = 32
      Height = 13
      Caption = 'Owner'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblContactStreetNum: TLabel
      Left = 290
      Top = 38
      Width = 41
      Height = 13
      Caption = 'Street #'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblContactStreetName: TLabel
      Left = 390
      Top = 29
      Width = 33
      Height = 26
      Alignment = taRightJustify
      Caption = 'Street Name'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object lblSuitePOBox: TLabel
      Left = 296
      Top = 57
      Width = 35
      Height = 26
      Alignment = taRightJustify
      Caption = 'Suite PO Box'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object lblContactCity: TLabel
      Left = 312
      Top = 92
      Width = 19
      Height = 13
      Caption = 'City'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 28
      Top = 92
      Width = 55
      Height = 13
      Caption = 'Main Phone'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblContactState: TLabel
      Left = 305
      Top = 119
      Width = 26
      Height = 13
      Caption = 'State'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblContactZip: TLabel
      Left = 409
      Top = 119
      Width = 14
      Height = 13
      Caption = 'Zip'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblLeadType: TLabel
      Left = 600
      Top = 66
      Width = 50
      Height = 13
      Caption = 'Lead Type'
    end
    object edContactStreet_Number: TcxDBTextEdit
      Left = 338
      Top = 35
      DataBinding.DataField = 'Street_Number'
      DataBinding.DataSource = dmPctToday.dsContractor
      Style.Color = 11777023
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 0
      Width = 50
    end
    object edContactStreet_Name: TcxDBTextEdit
      Left = 429
      Top = 35
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dmPctToday.dsContractor
      Style.Color = 11777023
      TabOrder = 1
      Width = 91
    end
    object edContactAddress2: TcxDBTextEdit
      Left = 338
      Top = 62
      DataBinding.DataField = 'Address2'
      DataBinding.DataSource = dmPctToday.dsContractor
      TabOrder = 2
      Width = 182
    end
    object cbContactCity: TcxDBComboBox
      Left = 338
      Top = 89
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dmPctToday.dsContractor
      Properties.Alignment.Vert = taBottomJustify
      Properties.Items.Strings = (
        'CA')
      Properties.Sorted = True
      Style.Color = 11777023
      TabOrder = 3
      Width = 182
    end
    object cbContactState: TcxDBComboBox
      Left = 338
      Top = 116
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dmPctToday.dsContractor
      Properties.Alignment.Vert = taBottomJustify
      Properties.Items.Strings = (
        'CA')
      Properties.Sorted = True
      Style.Color = 11777023
      TabOrder = 4
      Width = 50
    end
    object edContactZip: TcxDBTextEdit
      Left = 429
      Top = 116
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dmPctToday.dsContractor
      Style.Color = 11777023
      TabOrder = 5
      Width = 91
    end
    object lblLead_Provider: TcxLabel
      Left = 580
      Top = 38
      Caption = 'Lead Provider'
    end
    object edLead_Provider: TcxDBTextEdit
      Left = 656
      Top = 35
      BeepOnEnter = False
      DataBinding.DataField = 'Lead_Provider'
      DataBinding.DataSource = dmPctToday.dsContractor
      ParentFont = False
      Style.Color = 11777023
      TabOrder = 7
      Width = 121
    end
    object cbLeadType: TcxDBLookupComboBox
      Left = 656
      Top = 63
      BeepOnEnter = False
      DataBinding.DataField = 'Lead_Type'
      DataBinding.DataSource = dmPctToday.dsContractor
      ParentFont = False
      Properties.KeyFieldNames = 'Name'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListSource = dmPctToday.dsLeadTypes
      Style.Color = 11777023
      TabOrder = 8
      Width = 121
    end
    object lblLead_Category: TcxLabel
      Left = 575
      Top = 90
      Caption = 'Lead Category'
    end
    object cbLeadCategory: TcxDBLookupComboBox
      Left = 656
      Top = 89
      BeepOnEnter = False
      DataBinding.DataField = 'Lead_Category'
      DataBinding.DataSource = dmPctToday.dsContractor
      ParentFont = False
      Properties.KeyFieldNames = 'Name'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListSource = dmPctToday.dsLeadCategories
      Style.Color = 11777023
      TabOrder = 10
      OnEnter = cbLeadCategoryEnter
      Width = 121
    end
    object lblLead_Source: TcxLabel
      Left = 587
      Top = 116
      Caption = 'Lead Source'
    end
    object cbLeadSource: TcxDBComboBox
      Left = 656
      Top = 115
      BeepOnEnter = False
      DataBinding.DataField = 'Lead_Source'
      DataBinding.DataSource = dmPctToday.dsContractor
      Style.Color = 11777023
      TabOrder = 12
      OnEnter = cbLeadSourceEnter
      Width = 121
    end
    object edCompanyName: TcxDBTextEdit
      Left = 89
      Top = 35
      BeepOnEnter = False
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dmPctToday.dsContractor
      ParentFont = False
      Style.Color = 11777023
      TabOrder = 13
      Width = 150
    end
    object edOwner: TcxDBTextEdit
      Left = 89
      Top = 62
      BeepOnEnter = False
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dmPctToday.dsContractor
      ParentFont = False
      Style.Color = 11777023
      TabOrder = 14
      Width = 150
    end
    object edMainPhone: TcxDBTextEdit
      Left = 89
      Top = 89
      BeepOnEnter = False
      DataBinding.DataField = 'Phone'
      DataBinding.DataSource = dmPctToday.dsContractor
      ParentFont = False
      Style.Color = 11777023
      TabOrder = 15
      Width = 150
    end
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmPctToday.dbMPCS
    ProcedureName = 'spSendSQLEmail;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@USER'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@SUBJECT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@HTMLBODY'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@ATTACHMENT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end>
    Prepared = True
    Left = 542
    Top = 3
  end
end
