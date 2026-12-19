inherited frmLinkLead: TfrmLinkLead
  Left = 1961
  Top = 359
  Caption = 'Link to New Job Lead:'
  ClientHeight = 409
  ClientWidth = 647
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 665
  ExplicitHeight = 450
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 390
    Width = 647
    ExplicitTop = 390
    ExplicitWidth = 647
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 647
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmPctToday.imgLstButtonGlyphs
    ParentColor = False
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 8
      Top = 0
      Action = acSave
    end
    object ToolButton3: TToolButton
      Left = 47
      Top = 0
      Action = acCancel
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 647
    Height = 351
    Align = alClient
    TabOrder = 2
    object gvLinkLead: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsLinkLead
      DataController.KeyFieldNames = 'Lead_Number'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      object gvLinkLeadLead_Number: TcxGridDBColumn
        Caption = 'Lead #'
        DataBinding.FieldName = 'Lead_Number'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvLinkLeadAssigned_Sales_Person: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Assigned_Sales_Person'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvLinkLeadCustomer_Name: TcxGridDBColumn
        Caption = 'Customer Name'
        DataBinding.FieldName = 'Customer_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvLinkLeadContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvLinkLeadJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvLinkLeadCity: TcxGridDBColumn
        DataBinding.FieldName = 'City'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvLinkLeadLogin_Date: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'Login_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvLinkLeadLead_Provider: TcxGridDBColumn
        DataBinding.FieldName = 'Lead_Provider'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object gvLinkLeadLead_Type: TcxGridDBColumn
        DataBinding.FieldName = 'Lead_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
      end
      object gvLinkLeadLead_Category: TcxGridDBColumn
        DataBinding.FieldName = 'Lead_Category'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
      end
      object gvLinkLeadLead_Source: TcxGridDBColumn
        DataBinding.FieldName = 'Lead_Source'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object gvLinkLeadProject_Type: TcxGridDBColumn
        DataBinding.FieldName = 'Project_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
      end
      object gvLinkLeadStreet_Num: TcxGridDBColumn
        DataBinding.FieldName = 'Street_Num'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
      end
      object gvLinkLeadStreet_Name: TcxGridDBColumn
        DataBinding.FieldName = 'Street_Name'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object gvLinkLeadCustomerType: TcxGridDBColumn
        DataBinding.FieldName = 'CustomerType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
      end
      object gvLinkLeadContractorID: TcxGridDBColumn
        DataBinding.FieldName = 'ContractorID'
        DataBinding.IsNullValueType = True
        Visible = False
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvLinkLead
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Top = 122
  end
  inherited popmnuSystem: TJvPopupMenu
    Top = 222
  end
  inherited tmrCheckUpdate: TTimer
    Top = 172
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 272
  end
  object dsLinkLead: TDataSource
    DataSet = qryLinkLead
    Left = 258
    Top = 157
  end
  object qryLinkLead: TFDQuery
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM Leads_NewJobLeads '
      
        'WHERE Lead_Closed_Date is NULL AND Assigned_Sales_Person = :Assi' +
        'gnedSalesPerson')
    Left = 168
    Top = 157
    ParamData = <
      item
        Name = 'ASSIGNEDSALESPERSON'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object ActionList1: TActionList
    Images = dmPctToday.imgLstButtonGlyphs
    Left = 216
    Top = 56
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 10
      OnExecute = acCancelExecute
    end
  end
end
