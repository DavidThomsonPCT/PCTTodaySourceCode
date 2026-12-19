object frmHardwareFinishes: TfrmHardwareFinishes
  Left = 0
  Top = 0
  Caption = 'Hardware Finishes'
  ClientHeight = 508
  ClientWidth = 365
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 365
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 697
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 363
      Height = 39
      Align = alClient
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmHardwareProducts.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      ExplicitWidth = 695
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acPost
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 365
    Height = 467
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 697
    object grdFinishes: TcxGrid
      Left = 1
      Top = 1
      Width = 363
      Height = 465
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 695
      object tvFinishes: TcxGridDBTableView
        DataController.DataSource = dsFinishes
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvFinishesDescription
          end>
        NewItemRow.InfoText = 'Click here to add a new Hardware Finish'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmHardwareProducts.styOddRow
        OnCustomDrawColumnHeader = tvFinishesCustomDrawColumnHeader
        object tvFinishesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object tvFinishesDescription: TcxGridDBColumn
          Caption = 'Hardware Finishes'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 325
        end
      end
      object lvFinishes: TcxGridLevel
        GridView = tvFinishes
      end
    end
  end
  object alDB: TActionList
    Images = dmHardwareProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 168
    Top = 120
    object acNew: TAction
      Category = 'DBAction'
      Caption = '&New'
      Hint = 'Click to create a Finish Type'
      ShortCut = 16429
      OnExecute = acNewExecute
    end
    object acPost: TAction
      Category = 'DBAction'
      Caption = '&Post'
      Hint = 'Post all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acPostExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsFinishes: TDataSource
    DataSet = datFinishes
    Left = 72
    Top = 184
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS TypeCount '
      'FROM HardwareFinishes'
      'WHERE Description = :Description')
    Left = 72
    Top = 249
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object datFinishes: TFDQuery
    BeforePost = datFinishesBeforePost
    Connection = dmHardwareProducts.conHardware
    SQL.Strings = (
      'SELECT *'
      'FROM HardwareFinishes'
      'ORDER BY Description')
    Left = 72
    Top = 129
  end
end
