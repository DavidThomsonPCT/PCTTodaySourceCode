object frmOtherBusinesses: TfrmOtherBusinesses
  Left = 0
  Top = 0
  Caption = 'Other Businesses'
  ClientHeight = 335
  ClientWidth = 1228
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1228
    Height = 75
    Align = alTop
    Buttons = []
    Caption = 'Contractor Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 1503
    object Label1: TLabel
      Left = 104
      Top = 22
      Width = 27
      Height = 13
      Alignment = taCenter
      Caption = 'Name'
    end
    object Label2: TLabel
      Left = 1045
      Top = 22
      Width = 32
      Height = 13
      Alignment = taCenter
      Caption = 'Owner'
    end
    object Label3: TLabel
      Left = 250
      Top = 22
      Width = 41
      Height = 13
      Alignment = taCenter
      Caption = 'Street #'
    end
    object Label4: TLabel
      Left = 341
      Top = 22
      Width = 60
      Height = 13
      Alignment = taCenter
      Caption = 'Street Name'
    end
    object Label5: TLabel
      Left = 477
      Top = 22
      Width = 19
      Height = 13
      Alignment = taCenter
      Caption = 'City'
    end
    object Label6: TLabel
      Left = 541
      Top = 22
      Width = 26
      Height = 13
      Alignment = taCenter
      Caption = 'State'
    end
    object Label7: TLabel
      Left = 603
      Top = 22
      Width = 14
      Height = 13
      Alignment = taCenter
      Caption = 'Zip'
    end
    object Label8: TLabel
      Left = 679
      Top = 22
      Width = 30
      Height = 13
      Alignment = taCenter
      Caption = 'Phone'
    end
    object Label9: TLabel
      Left = 895
      Top = 22
      Width = 31
      Height = 13
      Alignment = taCenter
      Caption = 'Status'
    end
    object Label11: TLabel
      Left = 775
      Top = 22
      Width = 46
      Height = 13
      Alignment = taCenter
      Caption = 'License #'
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 5
      Top = 37
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 225
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 974
      Top = 37
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 171
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 230
      Top = 37
      DataBinding.DataField = 'Street_Number'
      DataBinding.DataSource = dsContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 81
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 311
      Top = 37
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 133
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 444
      Top = 37
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dsContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 89
    end
    object cxDBTextEdit6: TcxDBTextEdit
      Left = 533
      Top = 37
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 41
    end
    object cxDBTextEdit7: TcxDBTextEdit
      Left = 574
      Top = 37
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 72
    end
    object cxDBTextEdit8: TcxDBTextEdit
      Left = 647
      Top = 37
      DataBinding.DataField = 'Phone'
      DataBinding.DataSource = dsContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 99
    end
    object cxDBTextEdit9: TcxDBTextEdit
      Left = 852
      Top = 37
      DataBinding.DataField = 'Status'
      DataBinding.DataSource = dsContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 121
    end
    object cxDBTextEdit10: TcxDBTextEdit
      Left = 747
      Top = 37
      DataBinding.DataField = 'LicenseNumber'
      DataBinding.DataSource = dsContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 104
    end
    object Button1: TButton
      Left = 1156
      Top = 35
      Width = 49
      Height = 25
      Caption = 'Add '
      TabOrder = 10
      OnClick = Button1Click
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 75
    Width = 1228
    Height = 260
    Align = alClient
    Buttons = []
    Caption = 'Other Businesses'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = -394
    ExplicitTop = -123
    ExplicitWidth = 1490
    ExplicitHeight = 543
    object grdOther: TcxGrid
      Left = 1
      Top = 24
      Width = 1220
      Height = 229
      Align = alClient
      TabOrder = 0
      LookAndFeel.NativeStyle = False
      ExplicitWidth = 1482
      ExplicitHeight = 209
      object tvOther: TcxGridDBTableView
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
        OnEditing = tvOtherEditing
        DataController.DataModeController.SmartRefresh = True
        DataController.DataSource = dsLinked
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvOtherName
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.ShowEditButtons = gsebAlways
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
        OnCustomDrawColumnHeader = tvOtherCustomDrawColumnHeader
        object tvOtherID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 41
        end
        object tvOtherName: TcxGridDBColumn
          DataBinding.FieldName = 'Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 217
        end
        object tvOtherStreet_Number: TcxGridDBColumn
          Caption = 'Street #'
          DataBinding.FieldName = 'Street_Number'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvOtherStreet_Name: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvOtherCity: TcxGridDBColumn
          DataBinding.FieldName = 'City'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 87
        end
        object tvOtherState: TcxGridDBColumn
          Caption = 'St.'
          DataBinding.FieldName = 'State'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 43
        end
        object tvOtherZip: TcxGridDBColumn
          DataBinding.FieldName = 'Zip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 71
        end
        object tvOtherPhone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 99
        end
        object tvOtherLicenseNumber: TcxGridDBColumn
          Caption = 'License #'
          DataBinding.FieldName = 'LicenseNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 103
        end
        object tvOtherAcctStatus: TcxGridDBColumn
          DataBinding.FieldName = 'Status'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 124
        end
        object tvOtherOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 169
        end
        object tvOtherSales_Person: TcxGridDBColumn
          Caption = 'Sales Person'
          DataBinding.FieldName = 'Sales_Person'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvOtherAccountManagerID: TcxGridDBColumn
          DataBinding.FieldName = 'AccountManagerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvOtherUnlink: TcxGridDBColumn
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'UnLink'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvOtherUnlinkPropertiesButtonClick
        end
      end
      object lvOther: TcxGridLevel
        GridView = tvOther
      end
    end
  end
  object qryContractor: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'C.ID'#13#10#9',C.Name'#13#10#9',C.Owner'#13#10#9',C.Street_Number'#13#10#9',C.Stre' +
      'et_Name'#13#10#9',C.City'#13#10#9',C.State'#13#10#9',C.Zip'#13#10#9',C.Phone'#13#10#9',CO.Status'#13#10#9 +
      ',C.Sales_Person'#13#10#9',C.AccountManagerID'#13#10#9',C.LicenseNumber'#13#10'FROM m' +
      'pcs.dbo.Contractor C'#13#10#9'LEFT OUTER JOIN ContractorOpenClosedReaso' +
      'n CO ON  CO.ID = C.OpenClosedID'#13#10'WHERE C.ID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 10000000c
      end>
    Left = 48
    Top = 137
  end
  object dsContractor: TDataSource
    DataSet = qryContractor
    Left = 48
    Top = 185
  end
  object qryLinked: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @TABLE TABLE ' +
      '(ID INT)'#13#10#13#10'INSERT INTO @TABLE'#13#10'SELECT LinkedContractorID'#13#10'FROM ' +
      'ContractorLinked'#13#10'WHERE ContractorID = @CONTRACTORID'#13#10#13#10'INSERT I' +
      'NTO @TABLE'#13#10'SELECT ContractorID'#13#10'FROM ContractorLinked'#13#10'WHERE Li' +
      'nkedContractorID = @CONTRACTORID'#13#10#13#10'SELECT '#13#10#9'C.ID'#13#10#9',C.Name'#13#10#9',' +
      'C.Owner'#13#10#9',C.Street_Number'#13#10#9',C.Street_Name'#13#10#9',C.City'#13#10#9',C.State' +
      #13#10#9',C.Zip'#13#10#9',C.Phone'#13#10#9',CO.Status'#13#10#9',C.AcctStatus'#13#10#9',C.Sales_Per' +
      'son'#13#10#9',C.AccountManagerID'#13#10#9',C.LicenseNumber'#13#10'FROM mpcs.dbo.Cont' +
      'ractor C'#13#10#9'INNER JOIN @TABLE T ON T.ID = C.ID'#13#10#9'LEFT OUTER JOIN ' +
      'ContractorOpenClosedReason CO ON  CO.ID = C.OpenClosedID'#13#10
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = 1000
      end>
    Left = 160
    Top = 136
  end
  object dsLinked: TDataSource
    DataSet = qryLinked
    Left = 160
    Top = 184
  end
  object cmdAddLink: TADOCommand
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @LINKEDID INT' +
      ' = :LinkedID'#13#10#13#10'BEGIN TRY'#13#10#9'INSERT INTO ContractorLinked VALUES ' +
      '(@CONTRACTORID, @LINKEDID)'#13#10'END TRY'#13#10'BEGIN CATCH'#13#10#9'-- Nope'#13#10'END ' +
      'CATCH'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'LinkedID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 360
    Top = 179
  end
  object cmdUnLink: TADOCommand
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @LINKEDID INT' +
      ' = :LinkedID'#13#10#13#10'BEGIN TRY'#13#10#9'DELETE FROM ContractorLinked WHERE C' +
      'ontractorID = @CONTRACTORID AND LinkedContractorID = @LINKEDID'#13#10 +
      #9'DELETE FROM ContractorLinked WHERE ContractorID = @LINKEDID AND' +
      ' LinkedContractorID = @CONTRACTORID'#13#10'END TRY'#13#10'BEGIN CATCH'#13#10#9'-- N' +
      'ope'#13#10'END CATCH'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'LinkedID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 360
    Top = 235
  end
end
