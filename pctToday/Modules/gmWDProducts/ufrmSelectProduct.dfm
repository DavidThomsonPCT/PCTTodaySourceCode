object frmSelectProduct: TfrmSelectProduct
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Select Product'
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
  object pnlProduct: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 408
    Height = 76
    Align = alClient
    Buttons = []
    Caption = 'Seletc Product'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 400
    ExplicitHeight = 64
    object cxLabel1: TcxLabel
      Left = 16
      Top = 32
      Caption = 'Product'
    end
    object cbProductID: TcxDBLookupComboBox
      Left = 68
      Top = 31
      DataBinding.DataField = 'ProductID'
      DataBinding.DataSource = dsProductFinishes
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProductName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProducts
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
    ExplicitTop = 64
    ExplicitWidth = 400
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
      Left = 308
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      OnClick = btnCancelClick
      ExplicitLeft = 300
    end
  end
  object qryProducts: TFDQuery
    Connection = dmWDProducts.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT P.ID, P.ProductName'
      'FROM WDProducts P'
      #9'LEFT OUTER JOIN WDProductFinishes PF ON PF.ProductID = P.ID'
      'WHERE PF.ProductID IS NULL'
      'ORDER BY P.ProductName')
    Left = 248
    Top = 40
  end
  object dsProducts: TDataSource
    DataSet = qryProducts
    Left = 280
    Top = 40
  end
  object datProductFinishes: TFDQuery
    OnNewRecord = datProductFinishesNewRecord
    Connection = dmWDProducts.conMPCS
    SQL.Strings = (
      'SELECT ProductID'
      #9',FinishID'
      'FROM WDProductFinishes'
      'WHERE ProductID = -1')
    Left = 128
    Top = 32
  end
  object dsProductFinishes: TDataSource
    DataSet = datProductFinishes
    Left = 176
    Top = 32
  end
end
