object frmCPVendorFinishes: TfrmCPVendorFinishes
  Left = 0
  Top = 0
  Caption = 'Vendor Finishes'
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
      Images = dmCPProducts.ButtonImageList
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
  object pnlVendorFinishes: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 568
    Height = 317
    Align = alClient
    Buttons = []
    Caption = 'Vendor Finishes'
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
      ExplicitWidth = 261
      ExplicitHeight = 270
      Height = 271
      Width = 265
    end
    object cbVendorID: TcxDBLookupComboBox
      Left = 63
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
      Properties.OnChange = cbVendorIDPropertiesChange
      TabOrder = 1
      Width = 175
    end
    object cxLabel1: TcxLabel
      Left = 16
      Top = 32
      Caption = 'Vendor'
    end
  end
  object alDB: TActionList
    Images = dmCPProducts.ButtonImageList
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
      Caption = 'Add Vendor'
      Hint = 'Add Vendor'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datVendorFinishes: TFDQuery
    OnNewRecord = datVendorFinishesNewRecord
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT VF.VendorID'
      #9',VF.FinishID'
      'FROM CPVendorFinishes VF'
      #9'INNER JOIN Vendor V ON V.VendorID = VF.VendorID'
      'ORDER BY V.CompanyName'
      '')
    Left = 208
    Top = 151
  end
  object qryVendors: TFDQuery
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT V.VendorID, V.CompanyName'
      'FROM Vendor V'
      #9'INNER JOIN CPVendorFinishes VF ON VF.VendorID = V.VendorID'
      'ORDER BY V.CompanyName')
    Left = 64
    Top = 159
  end
  object dsVendorFinishes: TDataSource
    DataSet = datVendorFinishes
    Left = 240
    Top = 151
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 112
    Top = 159
  end
  object qryFinishes: TFDQuery
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CPFinishes'
      'ORDER BY Description')
    Left = 64
    Top = 215
  end
  object dsFinishes: TDataSource
    DataSet = qryFinishes
    Left = 104
    Top = 215
  end
  object qryVendorFinishesList: TFDQuery
    Connection = dmCPProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'VF.VendorID'
      #9',VF.FinishID'
      #9',V.CompanyName AS Vendor'
      #9',F.Description AS Finish'
      'FROM CPVendorFinishes VF'
      #9'INNER JOIN Vendor V ON V.VendorID = VF.VendorID'
      #9'LEFT OUTER JOIN CPFinishes F On F.ID = VF.FinishID'
      'WHERE V.CompanyName = :Vendor'
      'ORDER BY F.Description'
      '')
    Left = 336
    Top = 191
    ParamData = <
      item
        Name = 'VENDOR'
        DataType = ftString
        ParamType = ptInput
        Value = 'Daltile'
      end>
  end
  object dsVendorFinishesList: TDataSource
    DataSet = qryVendorFinishesList
    Left = 368
    Top = 191
  end
  object updVendorFinishes: TFDCommand
    Connection = dmCPProducts.conMPCS
    CommandText.Strings = (
      'DECLARE @VENDORID INT = :VendorID'
      'DECLARE @FINISHID INT = :FinishID'
      'DECLARE @CHECKED BIT = :Checked'
      ''
      'IF @CHECKED = 1'
      'BEGIN'
      #9'BEGIN TRY'
      #9#9#9'INSERT INTO CPVendorFinishes VALUES (@VENDORID, @FINISHID)'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9#9'-- '#39'Already Exisits'
      #9'END CATCH'#9
      'END'
      'ELSE'
      'BEGIN'
      
        #9'DELETE FROM CPVendorFinishes WHERE VendorID = @VENDORID AND Fin' +
        'ishID = @FINISHID'
      'END')
    ParamData = <
      item
        Name = 'VENDORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
  object qryVendor: TFDQuery
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT V.VendorID, V.CompanyName'
      'FROM Vendor V'
      #9'INNER JOIN CPVendorFinishes VF ON VF.VendorID = V.VendorID'
      'WHERE V.VendorID = :VendorID'
      'ORDER BY V.CompanyName')
    Left = 56
    Top = 279
    ParamData = <
      item
        Name = 'VENDORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datVendorFinish: TFDQuery
    OnNewRecord = datVendorFinishesNewRecord
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT VF.VendorID'
      #9',VF.FinishID'
      'FROM CPVendorFinishes VF'
      #9'INNER JOIN Vendor V ON V.VendorID = VF.VendorID'
      'WHERE VF.VendorID = :VendorID '
      'ORDER BY V.CompanyName'
      '')
    Left = 208
    Top = 207
    ParamData = <
      item
        Name = 'VENDORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 15
      end>
  end
end
