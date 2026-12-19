object frmContractorAliases: TfrmContractorAliases
  Left = 0
  Top = 0
  Caption = 'Contractor Alias'
  ClientHeight = 345
  ClientWidth = 521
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
    Width = 521
    Height = 57
    Align = alTop
    Buttons = []
    Caption = 'PCT Contractor'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 23
      Top = 27
      Width = 104
      Height = 13
      Alignment = taRightJustify
      Caption = 'PCT Contractor Name'
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 133
      Top = 24
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsPCTContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 276
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 57
    Width = 521
    Height = 288
    Align = alClient
    Buttons = []
    Caption = 'Permit Contractor'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdAlias: TcxGrid
      Left = 1
      Top = 24
      Width = 513
      Height = 257
      Align = alClient
      TabOrder = 0
      object tvAlias: TcxGridDBTableView
        OnDblClick = tvAliasDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvAliasEditing
        DataController.DataSource = dsAlias
        DataController.DetailKeyFieldNames = 'PermitContractor'
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvAliasPermitPermitContractorName
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvAliasPermitCount
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmJobLeads.styOddRow
        OnCustomDrawColumnHeader = tvAliasCustomDrawColumnHeader
        object tvAliasPermitPermitContractorName: TcxGridDBColumn
          Caption = 'Permit Contractor'
          DataBinding.FieldName = 'PermitContractorName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvAliasPCTContractorName: TcxGridDBColumn
          Caption = 'PCT Contractor'
          DataBinding.FieldName = 'PCTContractorName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvAliasContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvAliasPermitCount: TcxGridDBColumn
          Caption = '# of Permits'
          DataBinding.FieldName = 'PermitCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvAliasUnAssign: TcxGridDBColumn
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Un-assign'
              Default = True
              Hint = 'Click to Unassign this as an Alias'
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvAliasUnAssignPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          IsCaptionAssigned = True
        end
      end
      object lvAlias: TcxGridLevel
        GridView = tvAlias
      end
    end
  end
  object qryPCTContractor: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',Name'#13#10'FROM  mpcs.dbo.Contractor'#13#10'WHERE ID = :Contra' +
      'ctorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 80
    Top = 104
  end
  object qryAlias: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (ContractorID INT, PCTContractorName VARCHA' +
      'R(150), PermitContractorName VARCHAR(150))'#13#10'INSERT INTO @TABLE'#13#10 +
      'SELECT mpcs.dbo.Contractor.ID'#13#10#9',mpcs.dbo.Contractor.Name AS PCT' +
      'Contractor'#13#10#9',CPN.ContractorName AS PermitContractor'#13#10'FROM mpcs.' +
      'dbo.Contractor'#13#10'INNER JOIN ('#13#10#9'SELECT DISTINCT TOP (100) PERCENT' +
      ' ContractorName'#13#10#9#9',ContractorID'#13#10#9'FROM dbo.Permits'#13#10#9'WHERE (Con' +
      'tractorID IS NOT NULL)'#13#10#9') AS CPN ON mpcs.dbo.Contractor.ID = CP' +
      'N.ContractorID'#13#10#9'AND mpcs.dbo.Contractor.Name <> CPN.ContractorN' +
      'ame'#13#10#13#10'SELECT *'#13#10#9',(SELECT COUNT(*) FROM Jobleads.dbo.Permits WH' +
      'ERE ContractorName = PermitContractorName) AS PermitCount'#13#10'FROM ' +
      '@TABLE'#13#10'WHERE ContractorID = :ContractorID'#13#10'ORDER BY ContractorI' +
      'D'
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = 4
        Value = 57
      end>
    Left = 176
    Top = 119
  end
  object dsPCTContractor: TDataSource
    DataSet = qryPCTContractor
    Left = 80
    Top = 152
  end
  object dsAlias: TDataSource
    DataSet = qryAlias
    Left = 176
    Top = 167
  end
  object cmdResetContractorID: TADOCommand
    CommandText = 
      'UPDATE Permits SET ContractorID = NULL'#13#10'WHERE ContractorName = :' +
      'ContractorName'
    Connection = dmJobLeads.dbJobLeads
    Parameters = <
      item
        Name = 'ContractorName'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 240
    Top = 229
  end
end
