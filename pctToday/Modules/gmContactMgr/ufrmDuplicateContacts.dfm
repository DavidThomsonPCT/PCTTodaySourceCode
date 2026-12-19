inherited frmDuplicateContacts: TfrmDuplicateContacts
  Left = 413
  Top = 155
  Caption = 'Duplicate Contact Records'
  ClientHeight = 723
  ClientWidth = 1253
  ExplicitWidth = 1271
  ExplicitHeight = 763
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 704
    Width = 1253
    ExplicitTop = 704
    ExplicitWidth = 1261
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1253
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmContactMgr.imgLstButtonGlyphs
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTRefreshButton1: TPCTRefreshButton
      Left = 8
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'PCTRefreshButton1'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 94
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 133
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 172
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton3: TToolButton
      Left = 211
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 219
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton4: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnLinkContacts: TToolButton
      Left = 305
      Top = 0
      Hint = 'Link Selected Contacts...'
      Caption = 'Link Selected Contacts'
      ImageIndex = 24
      ParentShowHint = False
      ShowHint = True
      OnClick = btnLinkContactsClick
    end
    object ToolButton6: TToolButton
      Left = 344
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 1253
    Height = 665
    Align = alClient
    TabOrder = 2
    object gvDuplicateContacts: TcxGridDBTableView
      OnDblClick = gvDuplicateContactsDblClick
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnEditing = gvDuplicateContactsEditing
      DataController.DataSource = dmContactMgr.dsDuplicates
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvDuplicateContactsContact_type
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvDuplicateContactsContact_type
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmContactMgr.styOddRow
      object gvDuplicateContactsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 42
      end
      object gvDuplicateContactsLinked: TcxGridDBColumn
        DataBinding.FieldName = 'Linked'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvDuplicateContactsLinkID: TcxGridDBColumn
        Caption = 'Link ID'
        DataBinding.FieldName = 'LinkID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDuplicateContactsLinked_Date: TcxGridDBColumn
        Caption = 'Linked Date'
        DataBinding.FieldName = 'Linked_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvDuplicateContactsLinked_By: TcxGridDBColumn
        Caption = 'Linked By'
        DataBinding.FieldName = 'Linked_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvDuplicateContactsContact_type: TcxGridDBColumn
        Caption = 'Contact Type'
        DataBinding.FieldName = 'Contact_type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDuplicateContactsLead_Number: TcxGridDBColumn
        Caption = 'Lead ID'
        DataBinding.FieldName = 'Lead_Number'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDuplicateContactsJob_Number: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'Job_Number'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDuplicateContactsCompany_name: TcxGridDBColumn
        Caption = 'Company Name'
        DataBinding.FieldName = 'Company_name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvDuplicateContactsAcctStatus: TcxGridDBColumn
        Caption = 'Account Status'
        DataBinding.FieldName = 'AcctStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 96
      end
      object gvDuplicateContactsStatusDetail: TcxGridDBColumn
        Caption = 'Status Detail'
        DataBinding.FieldName = 'StatusDetail'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmContactMgr.dsStatusDetail
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object gvDuplicateContactsSales_Person: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Person'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object gvDuplicateContactsTitle: TcxGridDBColumn
        DataBinding.FieldName = 'Title'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDuplicateContactsFirst_Name: TcxGridDBColumn
        Caption = 'First Name'
        DataBinding.FieldName = 'First_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 80
      end
      object gvDuplicateContactsLast_Name: TcxGridDBColumn
        Caption = 'Last Name'
        DataBinding.FieldName = 'Last_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 80
      end
      object gvDuplicateContactsStreet_Number: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Alt_Street_Number'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDuplicateContactsStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Alt_Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvDuplicateContactsAddress2: TcxGridDBColumn
        Caption = 'Suite/PO Box'
        DataBinding.FieldName = 'Alt_Address2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvDuplicateContactsCity: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Alt_City'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDuplicateContactsState: TcxGridDBColumn
        DataBinding.FieldName = 'Alt_State'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 34
      end
      object gvDuplicateContactsZip: TcxGridDBColumn
        DataBinding.FieldName = 'Alt_Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object gvDuplicateContactsPhone: TcxGridDBColumn
        DataBinding.FieldName = 'Phone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvDuplicateContactsPhone_ext: TcxGridDBColumn
        Caption = 'Phone Ext'
        DataBinding.FieldName = 'Phone_ext'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvDuplicateContactsCell: TcxGridDBColumn
        DataBinding.FieldName = 'Cell'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvDuplicateContactsFax: TcxGridDBColumn
        DataBinding.FieldName = 'Fax'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvDuplicateContactsEmail: TcxGridDBColumn
        DataBinding.FieldName = 'Email'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvDuplicateContactsLogin_Date: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'Login_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvDuplicateContactsLogin_By: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'Login_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvDuplicateContactsLast_Update_On: TcxGridDBColumn
        Caption = 'Last Update On'
        DataBinding.FieldName = 'Last_Update_On'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvDuplicateContactsLast_Update_By: TcxGridDBColumn
        Caption = 'Last Update By'
        DataBinding.FieldName = 'Last_Update_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object Level1: TcxGridLevel
      GridView = gvDuplicateContacts
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 430
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 462
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 398
    Top = 6
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link2
    PrintTitle = 'Printing Internal Errors Report'
    Version = 0
    Left = 820
    Top = 1
    PixelsPerInch = 96
    object dxComponentPrinter1Link2: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        'PROPRIETARY AND CONFIDENTIAL')
      PrinterPage.PageFooter.LeftTitle.Strings = (
        'Precision Cabinets and Trim ')
      PrinterPage.PageFooter.RightTitle.Strings = (
        '[Page # of Pages #]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 43747.612205393520000000
      ReportTitle.Text = 'PCT Contact Manager Customer Records'
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
