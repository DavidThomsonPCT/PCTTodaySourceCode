object frmDoorStyles: TfrmDoorStyles
  Left = 0
  Top = 0
  Caption = 'Door Styles'
  ClientHeight = 785
  ClientWidth = 854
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
    Width = 854
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 852
      Height = 39
      Align = alClient
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmOptionChoices.ButtonImageList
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
    Width = 854
    Height = 744
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    object grdDoorStyles: TcxGrid
      Left = 1
      Top = 1
      Width = 852
      Height = 742
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvDoorStyles: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsDoorStyles
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvDoorStylesDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Door Style'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionChoices.styOddRow
        OnCustomDrawColumnHeader = tvDoorStylesCustomDrawColumnHeader
        object tvDoorStylesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object tvDoorStylesDescription: TcxGridDBColumn
          Caption = 'Door Style (Customer Name)'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 413
        end
        object tvDoorStylesOptionsPricingID: TcxGridDBColumn
          Caption = 'PCT Name'
          DataBinding.FieldName = 'OptionsPricingID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListSource = dsOptionsPricingDoors
          HeaderAlignmentHorz = taCenter
          Width = 400
        end
      end
      object lvDoorStyles: TcxGridLevel
        GridView = tvDoorStyles
      end
    end
  end
  object alDB: TActionList
    Images = dmOptionChoices.ButtonImageList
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
  object dsDoorStyles: TDataSource
    DataSet = datDoorStyles
    Left = 72
    Top = 184
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS TypeCount '
      'FROM ChoiceDoorStyles'
      
        'WHERE Description = :Description AND OptionsPricingID = :Options' +
        'PricingID'
      '')
    Left = 72
    Top = 249
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPTIONSPRICINGID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datDoorStyles: TFDQuery
    BeforePost = datDoorStylesBeforePost
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChoiceDoorStyles')
    Left = 72
    Top = 129
  end
  object qryOptionsPricingDoors: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT OPID'
      #9',Description'
      
        #9',CASE WHEN CHARINDEX('#39'- Group'#39',Terminology) <> 0 THEN RTRIM(SUB' +
        'STRING(Terminology,1,CHARINDEX('#39'- Group'#39',Terminology)-1)) ELSE T' +
        'erminology END AS Terminology'
      'FROM OptionsPricing '
      'WHERE [Type] = '#39'Doors'#39' AND Discontinued IS NULL'
      
        'ORDER BY dbo.fnAlphaOnly(Terminology), SUBSTRING(Terminology,CHA' +
        'RINDEX('#39'Group'#39',Terminology), LEN(Terminology))'
      '')
    Left = 320
    Top = 177
  end
  object dsOptionsPricingDoors: TDataSource
    DataSet = qryOptionsPricingDoors
    Left = 320
    Top = 233
  end
end
