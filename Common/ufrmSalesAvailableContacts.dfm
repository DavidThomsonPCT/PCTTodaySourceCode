inherited frmSalesAvailableContacts: TfrmSalesAvailableContacts
  Left = 1702
  Top = 142
  Caption = 'Available Contacts'
  ClientHeight = 318
  ClientWidth = 1077
  ExplicitWidth = 1095
  ExplicitHeight = 359
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 299
    Width = 1077
    ExplicitTop = 299
    ExplicitWidth = 1077
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 39
    Width = 1077
    Height = 260
    Align = alClient
    TabOrder = 1
    object gvavailablecontacts: TcxGridDBTableView
      OnDblClick = gvavailablecontactsDblClick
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
      object gvavailablecontactsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object gvavailablecontactsContact_Type: TcxGridDBColumn
        Caption = 'Contact Type'
        DataBinding.FieldName = 'Contact_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Width = 75
      end
      object gvavailablecontactsFirst_Name: TcxGridDBColumn
        Caption = 'First Name'
        DataBinding.FieldName = 'First_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvavailablecontactsLast_Name: TcxGridDBColumn
        Caption = 'Last Name'
        DataBinding.FieldName = 'Last_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvavailablecontactsCompany_Name: TcxGridDBColumn
        Caption = 'Company Name'
        DataBinding.FieldName = 'Company_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvavailablecontactsTitle: TcxGridDBColumn
        DataBinding.FieldName = 'Title'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvavailablecontactsPhone: TcxGridDBColumn
        Caption = 'Phone #'
        DataBinding.FieldName = 'Phone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvavailablecontactsPhone_ext: TcxGridDBColumn
        Caption = 'Ext.'
        DataBinding.FieldName = 'Phone_ext'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvavailablecontactsCell: TcxGridDBColumn
        Caption = 'Cell #'
        DataBinding.FieldName = 'Cell'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvavailablecontactsFax: TcxGridDBColumn
        Caption = 'Fax #'
        DataBinding.FieldName = 'Fax'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvavailablecontactsEmail: TcxGridDBColumn
        DataBinding.FieldName = 'Email'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvavailablecontacts
    end
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 1077
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmcontacts.imgList
    ParentColor = False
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
      ImageIndex = 15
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
