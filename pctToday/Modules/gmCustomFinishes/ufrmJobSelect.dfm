object frmJobSelect: TfrmJobSelect
  Left = 3198
  Top = 360
  Caption = 'Select Job #'
  ClientHeight = 168
  ClientWidth = 294
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object JvPanel1: TJvPanel
    Left = 0
    Top = 0
    Width = 294
    Height = 168
    Align = alClient
    TabOrder = 0
    object Label1: TLabel
      Left = 43
      Top = 58
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object lblPart: TLabel
      Left = 150
      Top = 58
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object Label2: TLabel
      Left = 20
      Top = 85
      Width = 51
      Height = 13
      Caption = 'Sales Date'
    end
    object lblText: TcxLabel
      Left = 73
      Top = 27
      Caption = 'Enter Job # for Custom Finish'
      TabOrder = 1
    end
    object btnCreate: TButton
      Left = 117
      Top = 109
      Width = 75
      Height = 25
      Caption = 'Create Finish'
      TabOrder = 2
      OnClick = btnCreateClick
    end
    object edJobNum: TcxTextEdit
      Left = 77
      Top = 55
      Properties.ValidateOnEnter = True
      Properties.OnEditValueChanged = edJobNumPropertiesEditValueChanged
      TabOrder = 0
      OnEnter = edJobNumEnter
      Width = 65
    end
    object dbApprovedSales: TcxDBDateEdit
      Left = 77
      Top = 82
      DataBinding.DataField = 'Approved_Sales'
      DataBinding.DataSource = dsJobSearch
      Enabled = False
      Properties.SaveTime = False
      Properties.ShowTime = False
      TabOrder = 3
      Width = 157
    end
    object lcPart: TcxLookupComboBox
      Left = 176
      Top = 55
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Part'
        end>
      Properties.ListSource = dsJobSearch
      Properties.OnEditValueChanged = lcPartPropertiesEditValueChanged
      TabOrder = 4
      Width = 58
    end
  end
  object qryJobSearch: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT ID, Jobnum, Part, Approved_Sales, Sales_Initial'
      'FROM PCJobData')
    Left = 84
    Top = 6
  end
  object dsJobSearch: TDataSource
    DataSet = qryJobSearch
    Left = 28
    Top = 6
  end
end
