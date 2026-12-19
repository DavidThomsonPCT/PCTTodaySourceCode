inherited frmPartCalculations: TfrmPartCalculations
  Left = 2104
  Top = 53
  Caption = 'Part Calculations'
  ClientHeight = 343
  ClientWidth = 914
  ExplicitWidth = 932
  ExplicitHeight = 383
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 324
    Width = 914
    ExplicitTop = 324
    ExplicitWidth = 914
  end
  object pnlMain: TPanel [1]
    Left = 0
    Top = 0
    Width = 914
    Height = 324
    Align = alClient
    TabOrder = 1
    object grdPartCalculations: TcxGrid
      Left = 1
      Top = 1
      Width = 912
      Height = 322
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvPartCalculations: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsPartCalculations
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Part Type'
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmParts.styOddRow
        Styles.Header = dmParts.styBold
        object tvPartCalculationsTotalPartID: TcxGridDBColumn
          Caption = 'Total Part ID'
          DataBinding.FieldName = 'TotalPartID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvPartCalculationsTotalPartIDStylesGetContentStyle
          Width = 69
        end
        object tvPartCalculationsTotalPart: TcxGridDBColumn
          Caption = 'Total Part'
          DataBinding.FieldName = 'TotalPart'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPartCalculationsPartID: TcxGridDBColumn
          Caption = 'Part ID'
          DataBinding.FieldName = 'PartID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvPartCalculationsPartIDStylesGetContentStyle
          Width = 70
        end
        object tvPartCalculationsSubPart: TcxGridDBColumn
          Caption = 'Sub Part'
          DataBinding.FieldName = 'SubPart'
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPartCalculationsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          HeaderAlignmentHorz = taCenter
          Width = 409
        end
      end
      object lvPartCalculations: TcxGridLevel
        GridView = tvPartCalculations
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 126
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  object qryPartCalculations: TADODataSet
    Connection = dmParts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PARTID INT = :PartID'#13#10#13#10'SELECT '#13#10#9'PC.TotalPartID'#13#10#9',CPM' +
      '.Part AS TotalPart'#13#10#9',PC.PartID'#13#10#9',CPD.Part AS SubPart'#13#10#9',PC.Com' +
      'ments'#13#10'FROM _MfgPartCalc PC'#13#10#9'INNER JOIN _vMfgConstructionParts ' +
      'CPM ON CPM.PartID = PC.TotalPartID'#13#10#9'INNER JOIN _vMfgConstructio' +
      'nParts CPD ON CPD.PartID = PC.PartID'#13#10'WHERE TotalPartID IN (SELE' +
      'CT DISTINCT TotalPartID FROM _MfgPartCalc WHERE TotalPartID = @P' +
      'ARTID OR PartID = @PARTID)'
    Parameters = <
      item
        Name = 'PartID'
        DataType = ftInteger
        Size = -1
        Value = 168
      end>
    Left = 128
    Top = 88
  end
  object dsPartCalculations: TDataSource
    DataSet = qryPartCalculations
    Left = 160
    Top = 88
  end
end
