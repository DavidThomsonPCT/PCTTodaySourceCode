inherited frmAvailableContacts: TfrmAvailableContacts
  Left = 1931
  Top = 240
  Caption = 'Available Contacts'
  ClientHeight = 318
  ClientWidth = 1072
  ExplicitWidth = 1090
  ExplicitHeight = 359
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 299
    Width = 1072
    ExplicitTop = 299
    ExplicitWidth = 1072
  end
  object grdAvailContacts: TcxGrid [1]
    Left = 0
    Top = 39
    Width = 1072
    Height = 260
    Align = alClient
    TabOrder = 1
    object tvAvailContacts: TcxGridDBTableView
      OnDblClick = tvAvailContactsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dmcontacts.dsavailable
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmcontacts.styOddRow
      object tvAvailContactsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvAvailContactsContact_Type: TcxGridDBColumn
        Caption = 'Contact Type'
        DataBinding.FieldName = 'Contact_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Width = 75
      end
      object tvAvailContactsFirst_Name: TcxGridDBColumn
        Caption = 'First Name'
        DataBinding.FieldName = 'First_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvAvailContactsLast_Name: TcxGridDBColumn
        Caption = 'Last Name'
        DataBinding.FieldName = 'Last_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvAvailContactsCompany_Name: TcxGridDBColumn
        Caption = 'Company Name'
        DataBinding.FieldName = 'Company_Name'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAvailContactsTitle: TcxGridDBColumn
        DataBinding.FieldName = 'Title'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAvailContactsPhone: TcxGridDBColumn
        Caption = 'Phone #'
        DataBinding.FieldName = 'Phone'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAvailContactsPhone_ext: TcxGridDBColumn
        Caption = 'Ext.'
        DataBinding.FieldName = 'Phone_ext'
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvAvailContactsCell: TcxGridDBColumn
        Caption = 'Cell #'
        DataBinding.FieldName = 'Cell'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAvailContactsFax: TcxGridDBColumn
        Caption = 'Fax #'
        DataBinding.FieldName = 'Fax'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAvailContactsEmail: TcxGridDBColumn
        DataBinding.FieldName = 'Email'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvAvailContactsStreet_Number: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Number'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvAvailContactsStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAvailContactsAddress2: TcxGridDBColumn
        Caption = 'Suite / PO Box'
        DataBinding.FieldName = 'Address2'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAvailContactsCity: TcxGridDBColumn
        DataBinding.FieldName = 'City'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAvailContactsState: TcxGridDBColumn
        DataBinding.FieldName = 'State'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvAvailContactsZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvAvailContacts: TcxGridLevel
      GridView = tvAvailContacts
    end
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 1072
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Images = dmcontacts.imgList
    TabOrder = 2
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 16
      Style = tbsSeparator
    end
    object btnChoose: TToolButton
      Left = 8
      Top = 0
      Hint = 'Choose this Contact...'
      Caption = 'btnChoose'
      ImageIndex = 11
      ParentShowHint = False
      ShowHint = True
      OnClick = btnChooseClick
    end
    object ToolButton2: TToolButton
      Left = 49
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 16
      Style = tbsSeparator
    end
    object btnAddContact: TToolButton
      Left = 57
      Top = 0
      Hint = 'Add New Contact..'
      Caption = 'Add New Contact'
      ImageIndex = 16
      ParentShowHint = False
      ShowHint = True
      OnClick = btnAddContactClick
    end
    object ToolButton3: TToolButton
      Left = 98
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 17
      Style = tbsSeparator
    end
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 378
    Top = 4
  end
end
