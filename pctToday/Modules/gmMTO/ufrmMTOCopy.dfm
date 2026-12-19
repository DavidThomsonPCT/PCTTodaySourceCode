object frmMTOCopy: TfrmMTOCopy
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Copy MTO'
  ClientHeight = 327
  ClientWidth = 529
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 529
    Height = 92
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'MTO Notes'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object mNotes: TcxDBMemo
      Left = 7
      Top = 24
      DataBinding.DataField = 'MTO_Notes'
      DataBinding.DataSource = dsMTO
      Enabled = False
      Style.Color = clWindow
      TabOrder = 0
      Height = 55
      Width = 508
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 92
    Width = 529
    Height = 194
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'MTO Items'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdItems: TcxGrid
      Left = 1
      Top = 24
      Width = 521
      Height = 163
      Align = alClient
      TabOrder = 0
      object tvItems: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsMTOOrders
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvItemsPartNum
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsSelection.MultiSelect = True
        OptionsSelection.CheckBoxVisibility = [cbvDataRow]
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmMTO.styOddRow
        object tvItemsMTO_ID: TcxGridDBColumn
          Caption = 'MTO ID'
          DataBinding.FieldName = 'MTO_ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 63
        end
        object tvItemsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvItemsPartNum: TcxGridDBColumn
          Caption = 'Part#'
          DataBinding.FieldName = 'PartNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 108
        end
        object tvItemsPartDescription: TcxGridDBColumn
          Caption = 'Part Description'
          DataBinding.FieldName = 'PartDescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 357
        end
      end
      object lvItems: TcxGridLevel
        GridView = tvItems
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 286
    Width = 529
    Height = 41
    Align = alBottom
    TabOrder = 2
    DesignSize = (
      529
      41)
    object btnCopy: TButton
      Left = 20
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Copy'
      TabOrder = 0
      OnClick = btnCopyClick
    end
    object btnClose: TButton
      Left = 433
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Close'
      TabOrder = 1
      OnClick = btnCloseClick
    end
  end
  object dsNewMTO: TDataSource
    DataSet = datNewMTO
    Left = 342
    Top = 32
  end
  object dsMTOOrders: TDataSource
    DataSet = qryMTOOrders
    Left = 96
    Top = 141
  end
  object ADOCommand1: TADOCommand
    Connection = dmMTO.dbMPCS
    Parameters = <>
    Left = 88
    Top = 23
  end
  object dsMTO: TDataSource
    DataSet = qryMTO
    Left = 213
    Top = 32
  end
  object dsNewMTOOrders: TDataSource
    DataSet = datNewMTOOrders
    Left = 295
    Top = 140
  end
  object qryMTO: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' M.ID'
      #9',M.JobID'
      #9',M.MTO_LoggedInDate'
      #9',M.MTO_LoggedInBy'
      #9',M.MTO_Stage'
      #9',M.MTO_Notes'
      'FROM MTO M'
      'WHERE M.ID = :MTOID')
    Left = 184
    Top = 32
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datNewMTO: TFDQuery
    OnNewRecord = datNewMTONewRecord
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT '
      #9' M.ID'
      #9',M.JobID'
      #9',M.MTO_LoggedInDate'
      #9',M.MTO_LoggedInBy'
      #9',M.MTO_Stage'
      #9',M.MTO_Notes'
      'FROM MTO M'
      'WHERE M.ID = :MTOID')
    Left = 312
    Top = 32
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datNewMTOOrders: TFDQuery
    OnNewRecord = datNewMTOOrdersNewRecord
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT '
      #9' MO.MTO_ID'
      #9',MO.ID'
      #9',MO.PartNum'
      #9',MO.PartDescription'
      'FROM MTO_Orders MO '
      'WHERE MO.MTO_ID = :MTOID')
    Left = 264
    Top = 140
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryMTOOrders: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' MO.MTO_ID'
      #9',MO.ID'
      #9',MO.PartNum'
      #9',MO.PartDescription'
      'FROM MTO_Orders MO '
      'WHERE MO.MTO_ID = :MTOID')
    Left = 66
    Top = 141
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
