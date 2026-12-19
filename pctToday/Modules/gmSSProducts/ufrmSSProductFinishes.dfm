object frmSSProductFinishes: TfrmSSProductFinishes
  Left = 0
  Top = 0
  Caption = 'Product Finishes'
  ClientHeight = 358
  ClientWidth = 568
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 568
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 564
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmSSProducts.ButtonImageList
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
      object ToolButton2: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlProductFinishes: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 568
    Height = 317
    Align = alClient
    Buttons = []
    Caption = 'Product Finishes'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 564
    ExplicitHeight = 316
    DesignSize = (
      562
      311)
    object cgFinishes: TcxCheckGroup
      Left = 272
      Top = 26
      Anchors = [akLeft, akTop, akRight, akBottom]
      Caption = 'Available Finishes'
      Properties.Columns = 2
      Properties.Items = <>
      Properties.OnEditValueChanged = cgFinishesPropertiesEditValueChanged
      TabOrder = 0
      ExplicitWidth = 257
      ExplicitHeight = 270
      Height = 271
      Width = 261
    end
    object cbProductID: TcxDBLookupComboBox
      Left = 63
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
      Properties.OnChange = cbProductIDPropertiesChange
      TabOrder = 1
      Width = 175
    end
    object cxLabel1: TcxLabel
      Left = 16
      Top = 32
      Caption = 'Product'
    end
  end
  object alDB: TActionList
    Images = dmSSProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 152
    Top = 112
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
      Caption = 'Add Product'
      Hint = 'Add Product'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datProductFinishes: TFDQuery
    OnNewRecord = datProductFinishesNewRecord
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT PF.ProductID'
      #9',PF.FinishID'
      'FROM SSProductFinishes PF'
      #9'INNER JOIN SSProducts P ON P.ID = PF.ProductID'
      'ORDER BY P.ProductName'
      '')
    Left = 208
    Top = 151
  end
  object qryProducts: TFDQuery
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT P.ID, P.ProductName'
      'FROM SSProducts P'
      #9'INNER JOIN SSProductFinishes PF ON PF.ProductID = P.ID'
      'ORDER BY P.ProductName')
    Left = 48
    Top = 127
  end
  object dsProductFinishes: TDataSource
    DataSet = datProductFinishes
    Left = 240
    Top = 151
  end
  object dsProducts: TDataSource
    DataSet = qryProducts
    Left = 88
    Top = 127
  end
  object qryFinishes: TFDQuery
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM SSFinishes'
      'ORDER BY Description')
    Left = 64
    Top = 215
  end
  object dsFinishes: TDataSource
    DataSet = qryFinishes
    Left = 104
    Top = 215
  end
  object qryProductFinishesList: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'PF.ProductID'
      #9',PF.FinishID'
      #9',P.ProductName'
      #9',F.Description AS Finish'
      'FROM SSProductFinishes PF'
      #9'INNER JOIN SSProducts P ON P.ID = PF.ProductID'
      #9'LEFT OUTER JOIN SSFinishes F ON F.ID = PF.FinishID'
      'WHERE P.ProductName = :Product'
      'ORDER BY F.Description'
      '')
    Left = 336
    Top = 191
    ParamData = <
      item
        Name = 'PRODUCT'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProductFinishesList: TDataSource
    DataSet = qryProductFinishesList
    Left = 368
    Top = 191
  end
  object updProductFinishes: TFDCommand
    Connection = dmSSProducts.conMPCS
    CommandText.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @FINISHID INT = :FinishID'
      'DECLARE @CHECKED BIT = :Checked'
      ''
      'IF @CHECKED = 1'
      'BEGIN'
      #9'BEGIN TRY'
      #9#9#9'INSERT INTO SSProductFinishes VALUES (@PRODUCTID, @FINISHID)'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9#9'-- '#39'Already Exisits'
      #9'END CATCH'#9
      'END'
      'ELSE'
      'BEGIN'
      
        #9'DELETE FROM SSProductFinishes WHERE ProductID = @PRODUCTID AND ' +
        'FinishID = @FINISHID'
      'END')
    ParamData = <
      item
        Name = 'PRODUCTID'
        ParamType = ptInput
      end
      item
        Name = 'FINISHID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHECKED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 344
    Top = 272
  end
  object qryProduct: TFDQuery
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT P.ID, P.ProductName'
      'FROM SSProducts P'
      #9'INNER JOIN SSProductFinishes PF ON PF.ProductID = P.ID'
      'WHERE P.ID = :ProductID'
      'ORDER BY P.ProductName')
    Left = 56
    Top = 279
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datProductFinish: TFDQuery
    OnNewRecord = datProductFinishesNewRecord
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT PF.ProductID'
      #9',PF.FinishID'
      'FROM SSProductFinishes PF'
      #9'INNER JOIN SSProducts P ON P.ID = PF.ProductID'
      'WHERE PF.ProductID = :ProductID '
      'ORDER BY P.ProductName'
      '')
    Left = 208
    Top = 207
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
