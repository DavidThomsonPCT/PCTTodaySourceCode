object frmSelectVendor: TfrmSelectVendor
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Select Vendor'
  ClientHeight = 117
  ClientWidth = 408
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlVendor: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 408
    Height = 76
    Align = alClient
    Buttons = []
    Caption = 'Seletc Vendor'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitLeft = -8
    ExplicitTop = -40
    ExplicitWidth = 628
    ExplicitHeight = 167
    object cxLabel1: TcxLabel
      Left = 21
      Top = 32
      Caption = 'Vendor'
    end
    object cbVendorID: TcxDBLookupComboBox
      Left = 68
      Top = 31
      DataBinding.DataField = 'VendorID'
      DataBinding.DataSource = dsVendorFinishes
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'VendorID'
      Properties.ListColumns = <
        item
          FieldName = 'CompanyName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsVendors
      TabOrder = 1
      Width = 285
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 76
    Width = 408
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitLeft = 128
    ExplicitTop = 304
    ExplicitWidth = 185
    DesignSize = (
      408
      41)
    object btnOK: TButton
      Left = 24
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOKClick
    end
    object btnCancel: TButton
      Left = 316
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      OnClick = btnCancelClick
      ExplicitLeft = 536
    end
  end
  object qryVendors: TFDQuery
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT V.VendorID, V.CompanyName'
      'FROM Vendor V'
      #9'LEFT OUTER JOIN CPVendorFinishes VF ON VF.VendorID = V.VendorID'
      'WHERE VF.VendorID IS NULL'
      'ORDER BY V.CompanyName')
    Left = 248
    Top = 40
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 280
    Top = 40
  end
  object datVendorFinishes: TFDQuery
    OnNewRecord = datVendorFinishesNewRecord
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT VendorID'
      #9',FinishID'
      'FROM CPVendorFinishes'
      'WHERE VendorID = -1')
    Left = 128
    Top = 32
  end
  object dsVendorFinishes: TDataSource
    DataSet = datVendorFinishes
    Left = 176
    Top = 32
  end
end
