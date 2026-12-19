object frmDepartmentEmails: TfrmDepartmentEmails
  Left = 0
  Top = 0
  Caption = 'Department Emails'
  ClientHeight = 508
  ClientWidth = 867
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
    Width = 867
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 422
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 865
      Height = 39
      Align = alClient
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmShopErrors.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      ExplicitWidth = 420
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
    Width = 867
    Height = 467
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 422
    object grdEmails: TcxGrid
      Left = 1
      Top = 1
      Width = 865
      Height = 465
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 420
      object tvEmails: TcxGridDBTableView
        DataController.DataSource = dsDepartmentEmails
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvEmailsDepartment
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvEmailsDepartment
          end>
        NewItemRow.InfoText = 'Click here to add a new Dept / Email'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmShopErrors.styOddRow
        OnCustomDrawColumnHeader = tvEmailsCustomDrawColumnHeader
        object tvEmailsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvEmailsDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            'Custom'
            'Doors'
            'Engineering'
            'Face Frame'
            'Final Assembly'
            'Finishing'
            'Milling'
            'Molding'
            'Nailing'
            'Sanding'
            'Storage'
            'Workorder')
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvEmailsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 387
        end
      end
      object lvEmails: TcxGridLevel
        GridView = tvEmails
      end
    end
  end
  object alDB: TActionList
    Images = dmShopErrors.ButtonImageList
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
  object dsDepartmentEmails: TDataSource
    DataSet = datDepartmentEmails
    Left = 72
    Top = 184
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmShopErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS TypeCount '
      'FROM ShopErrorsDepartmentEmails'
      'WHERE Department = :Department'
      #9'AND Email = :Email')
    Left = 72
    Top = 249
    ParamData = <
      item
        Name = 'DEPARTMENT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EMAIL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object datDepartmentEmails: TFDQuery
    BeforePost = datDepartmentEmailsBeforePost
    Connection = dmShopErrors.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ShopErrorsDepartmentEmails')
    Left = 72
    Top = 129
  end
end
