inherited frmCheckResult: TfrmCheckResult
  Left = 2169
  Top = 375
  Caption = 'Results for WIP % Sum Check:'
  ClientHeight = 276
  ClientWidth = 819
  ExplicitWidth = 837
  ExplicitHeight = 317
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 257
    Width = 819
    ExplicitTop = 257
    ExplicitWidth = 819
  end
  object cxGrid: TcxGrid [1]
    Left = 0
    Top = 0
    Width = 819
    Height = 257
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.SkinName = ''
    object gvCheckResults: TcxGridDBTableView
      FilterBox.Visible = fvNever
      DataController.DataSource = dmWIP.dsCheckResults
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0.00%;(0.00%)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0.00%;(0.00%)'
          Kind = skSum
          Position = spFooter
        end
        item
          Kind = skCount
          Position = spFooter
          FieldName = 'ctJobID'
          Column = gvCheckResultsJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Sales_Amount'
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount'
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_Size_Final'
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJob'
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Number_Of_Units'
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_SIZE'
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJobEng'
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'AddedAmount'
        end
        item
          Format = ',0.0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'AddedLF'
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Sales_Amount'
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_SIZE'
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          FieldName = 'JobNum'
          Column = gvCheckResultsJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TotalTimeOnJob'
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'Number_Of_Units'
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TotalTimeOnJobEng'
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '0.00'
          Kind = skAverage
        end
        item
          Format = '0.00'
          Kind = skAverage
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'AddedAmount'
        end
        item
          Format = ',0.0;(,0)'
          Kind = skSum
          FieldName = 'AddedLF'
        end>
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
      Styles.ContentOdd = dmWIP.styOddRow
      OnCustomDrawColumnHeader = gvCheckResultsCustomDrawColumnHeader
      object gvCheckResultsctjobid: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvCheckResultsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 60
      end
      object gvCheckResultsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object gvCheckResultsSales_Class: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvCheckResultsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvCheckResultsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvCheckResultsJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCheckResultsShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvCheckResultsShippedGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCheckResultsCurrentPercent: TcxGridDBColumn
        Caption = 'Current Job WIP %'
        DataBinding.FieldName = 'WIPPercent'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvCheckResultsCurrentPercentGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCheckResultsTotalAddedPercent: TcxGridDBColumn
        Caption = 'Total Added WIP %'
        DataBinding.FieldName = 'AddedWIP'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvCheckResultsCurrentPercentGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCheckResultsPercentDate: TcxGridDBColumn
        Caption = 'Last WIP % Date'
        DataBinding.FieldName = 'PercentDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvCheckResultsShippedGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object Level1: TcxGridLevel
      GridView = gvCheckResults
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 176
    Top = 48
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 208
    Top = 48
  end
  inherited tmrCheckUpdate: TTimer
    Left = 144
    Top = 48
  end
end
