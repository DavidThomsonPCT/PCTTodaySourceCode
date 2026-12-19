object frmSearchForEmployee: TfrmSearchForEmployee
  Left = 0
  Top = 0
  Caption = 'Employee Search'
  ClientHeight = 367
  ClientWidth = 892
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
    Width = 892
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 54
      Top = 11
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'Find'
    end
    object edtSearch: TEdit
      Left = 80
      Top = 8
      Width = 161
      Height = 21
      TabOrder = 0
      OnKeyDown = edtSearchKeyDown
    end
  end
  object grdSearch: TcxGrid
    Left = 0
    Top = 41
    Width = 892
    Height = 326
    Align = alClient
    TabOrder = 1
    object tvSearch: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsSearch
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSearchID
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmTimeCards.styOddRow
      object tvSearchID: TcxGridDBColumn
        Caption = 'Emp. ID'
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object tvSearchLegalFirstName: TcxGridDBColumn
        Caption = 'Legal First Name'
        DataBinding.FieldName = 'LegalFirstName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 124
      end
      object tvSearchLegalLastName: TcxGridDBColumn
        Caption = 'Legal Last Name'
        DataBinding.FieldName = 'LegalLastName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 133
      end
      object tvSearchContactName: TcxGridDBColumn
        Caption = 'Contact Name'
        DataBinding.FieldName = 'ContactName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 118
      end
      object tvSearchFullName: TcxGridDBColumn
        Caption = 'Full Name'
        DataBinding.FieldName = 'FullName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 179
      end
      object tvSearchTermDate: TcxGridDBColumn
        Caption = 'Term. Date'
        DataBinding.FieldName = 'TermDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSearchSubDept: TcxGridDBColumn
        Caption = 'Sub Dept'
        DataBinding.FieldName = 'SubDept'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 147
      end
    end
    object lvSearch: TcxGridLevel
      GridView = tvSearch
    end
  end
  object qrySearch: TADODataSet
    Connection = dmTimeCards.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SEARCH VARCHAR(50) = :Search'#13#10#13#10'SET @SEARCH = '#39'%'#39'+@SEAR' +
      'CH+'#39'%'#39#13#10'SELECT '#13#10#9'ID'#13#10#9',LegalFirstName'#13#10#9',LegalLastName'#13#10#9',Conta' +
      'ctName'#13#10#9',FullName'#13#10#9',TermDate'#13#10#9',SubDept'#13#10'FROM Training_Employe' +
      'es'#13#10'WHERE LegalFirstName LIKE @SEARCH'#13#10#9'OR LegalLastName LIKE @S' +
      'EARCH'#13#10#9'OR ContactName LIKE @SEARCH'#13#10'ORDER BY LegalLastName'
    Parameters = <
      item
        Name = 'Search'
        DataType = ftString
        Size = 4
        Value = 'sand'
      end>
    Left = 72
    Top = 168
  end
  object dsSearch: TDataSource
    DataSet = qrySearch
    Left = 144
    Top = 168
  end
end
