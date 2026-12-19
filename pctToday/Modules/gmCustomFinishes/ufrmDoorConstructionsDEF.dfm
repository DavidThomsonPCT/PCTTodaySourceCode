object frmDoorConstructionsDEF: TfrmDoorConstructionsDEF
  Left = 0
  Top = 0
  Caption = 'Door Construction'
  ClientHeight = 446
  ClientWidth = 337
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
    Width = 337
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 525
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmCustomFinishes.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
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
    Width = 337
    Height = 405
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 525
    object grdDoorConstructions: TcxGrid
      Left = 1
      Top = 1
      Width = 335
      Height = 403
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitLeft = 209
      ExplicitTop = 169
      ExplicitWidth = 523
      object tvDoorConstructions: TcxGridDBTableView
        DataController.DataSource = dsDoorConstructions
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvDoorConstructionsDescription
          end>
        NewItemRow.InfoText = 'Click here to add a new Door Construction'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCustomFinishes.styOddRow
        Styles.Header = dmCustomFinishes.styBold
        OnCustomDrawColumnHeader = tvDoorConstructionsCustomDrawColumnHeader
        object tvDoorConstructionsID: TcxGridDBColumn
          Caption = 'Location ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvDoorConstructionsDescription: TcxGridDBColumn
          Caption = 'Door Construction'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
      end
      object lvDoorConstructions: TcxGridLevel
        GridView = tvDoorConstructions
      end
    end
  end
  object alDB: TActionList
    Images = dmCustomFinishes.imgList
    OnUpdate = alDBUpdate
    Left = 160
    Top = 112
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
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acPostExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsDoorConstructions: TDataSource
    DataSet = datDoorConstructions
    Left = 104
    Top = 248
  end
  object datDoorConstructions: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM DoorConstructions'
      'ORDER BY Description')
    Left = 104
    Top = 193
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS RecordCount'
      'FROM DoorConstructions'
      'WHERE Description = :Description')
    Left = 232
    Top = 113
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
