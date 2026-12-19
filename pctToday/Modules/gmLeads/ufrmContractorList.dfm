object frmContractorList: TfrmContractorList
  Left = 0
  Top = 0
  Caption = 'Contractor List'
  ClientHeight = 445
  ClientWidth = 1160
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1160
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 288
    ExplicitTop = 80
    ExplicitWidth = 185
    object Label1: TLabel
      Left = 20
      Top = 14
      Width = 75
      Height = 13
      Alignment = taRightJustify
      Caption = 'Find Contractor'
    end
    object edtSearch: TEdit
      Left = 101
      Top = 11
      Width = 172
      Height = 21
      TabOrder = 0
      OnKeyDown = edtSearchKeyDown
    end
  end
  object grdList: TcxGrid
    Left = 0
    Top = 41
    Width = 1160
    Height = 404
    Hint = 'Double Click to Add'
    Align = alClient
    TabOrder = 1
    LookAndFeel.NativeStyle = False
    ExplicitLeft = -297
    ExplicitTop = 24
    ExplicitWidth = 1220
    ExplicitHeight = 229
    object tvList: TcxGridDBTableView
      OnDblClick = tvListDblClick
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
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvListEditing
      DataController.DataModeController.SmartRefresh = True
      DataController.DataSource = dsList
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvListName
        end>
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
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupByBox = False
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmcontacts.styOddRow
      Styles.Header = dmLeads.styBold
      OnCustomDrawColumnHeader = tvListCustomDrawColumnHeader
      object tvListID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 41
      end
      object tvListName: TcxGridDBColumn
        DataBinding.FieldName = 'Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 217
      end
      object tvListStreet_Number: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Number'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvListStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 135
      end
      object tvListCity: TcxGridDBColumn
        DataBinding.FieldName = 'City'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object tvListState: TcxGridDBColumn
        Caption = 'St.'
        DataBinding.FieldName = 'State'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 43
      end
      object tvListZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object tvListPhone: TcxGridDBColumn
        DataBinding.FieldName = 'Phone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 99
      end
      object tvListLicenseNumber: TcxGridDBColumn
        Caption = 'License #'
        DataBinding.FieldName = 'LicenseNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object tvListAcctStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 124
      end
      object tvListOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 169
      end
      object tvListSales_Person: TcxGridDBColumn
        Caption = 'Sales Person'
        DataBinding.FieldName = 'Sales_Person'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvListAccountManagerID: TcxGridDBColumn
        DataBinding.FieldName = 'AccountManagerID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvList: TcxGridLevel
      GridView = tvList
    end
  end
  object qryList: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SEARCH VARCHAR(150) = :Search'#13#10#13#10'SELECT '#13#10#9'C.ID'#13#10#9',C.Na' +
      'me'#13#10#9',C.Owner'#13#10#9',C.Street_Number'#13#10#9',C.Street_Name'#13#10#9',C.City'#13#10#9',C' +
      '.State'#13#10#9',C.Zip'#13#10#9',C.Phone'#13#10#9',CO.Status'#13#10#9',C.Sales_Person'#13#10#9',C.A' +
      'ccountManagerID'#13#10#9',C.LicenseNumber'#13#10'FROM mpcs.dbo.Contractor C'#13#10 +
      #9'LEFT OUTER JOIN ContractorOpenClosedReason CO ON  CO.ID = C.Ope' +
      'nClosedID'#13#10'WHERE REPLACE(REPLACE(REPLACE(Name,'#39' '#39','#39#39'),'#39','#39','#39#39'),'#39'.' +
      #39','#39#39')  LIKE '#39'%'#39'+@SEARCH+'#39'%'#39
    Parameters = <
      item
        Name = 'Search'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 88
    Top = 128
  end
  object dsList: TDataSource
    DataSet = qryList
    Left = 88
    Top = 184
  end
end
