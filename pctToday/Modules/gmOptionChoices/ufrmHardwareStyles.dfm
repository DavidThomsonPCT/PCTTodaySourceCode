object frmHardwareStyles: TfrmHardwareStyles
  Left = 0
  Top = 0
  Caption = 'Hardware Styles / Collection'
  ClientHeight = 617
  ClientWidth = 841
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
    Width = 841
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 597
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 839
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
      ExplicitWidth = 595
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
    Width = 841
    Height = 576
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 597
    ExplicitHeight = 467
    object grdHardwareStyles: TcxGrid
      Left = 1
      Top = 1
      Width = 839
      Height = 574
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 595
      ExplicitHeight = 465
      object tvHardwareStyles: TcxGridDBTableView
        PopupMenu = pmImage
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsHardwareStyles
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvHardwareStylesDescription
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvHardwareStylesDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Hardware Style'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionChoices.styOddRow
        OnCustomDrawColumnHeader = tvHardwareStylesCustomDrawColumnHeader
        object tvHardwareStylesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object tvHardwareStylesDescription: TcxGridDBColumn
          Caption = 'Hardware Style / Collection'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 328
        end
        object tvHardwareStylesHardwareApplicationID: TcxGridDBColumn
          Caption = 'Hardware Application'
          DataBinding.FieldName = 'HardwareApplicationID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsApplications
          HeaderAlignmentHorz = taCenter
          Width = 316
        end
        object tvHardwareStylesCatalogImage: TcxGridDBColumn
          Caption = 'Catalog Image'
          DataBinding.FieldName = 'CatalogImage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxImageProperties'
          HeaderAlignmentHorz = taCenter
          Width = 157
        end
      end
      object lvHardwareStyles: TcxGridLevel
        GridView = tvHardwareStyles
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
  object dsHardwareStyles: TDataSource
    DataSet = datHardwareStyles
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
      'FROM ChoiceHardwareStyles'
      'WHERE Description = :Description '
      #9'AND HardwareApplicationID = :HardwareApplicationID'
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
        Name = 'HARDWAREAPPLICATIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datHardwareStyles: TFDQuery
    BeforePost = datHardwareStylesBeforePost
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChoiceHardwareStyles')
    Left = 72
    Top = 129
  end
  object qryApplications: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ChoiceHardwareApplications'
      'ORDER BY Description'
      '')
    Left = 272
    Top = 209
  end
  object dsApplications: TDataSource
    DataSet = qryApplications
    Left = 272
    Top = 265
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdHardwareStyles
    PopupMenus = <>
    Left = 72
    Top = 305
  end
  object pmImage: TPopupMenu
    Left = 496
    Top = 265
    object ViewImage1: TMenuItem
      Caption = 'View Image'
      OnClick = ViewImage1Click
    end
  end
end
