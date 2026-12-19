object frmLinkedJobs: TfrmLinkedJobs
  Left = 0
  Top = 0
  Caption = 'Job Duplicate Information'
  ClientHeight = 624
  ClientWidth = 1165
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1165
    Height = 624
    Align = alClient
    Buttons = []
    Caption = 'Job Duplicate Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdLinked: TcxGrid
      Left = 1
      Top = 24
      Width = 1157
      Height = 593
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvLinked: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsLinked
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvLinkedJobNum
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
            Column = tvLinkedCabBidAmount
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
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvLinkedJobNum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvLinkedCabBidAmount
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
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.MultiSelect = True
        OptionsSelection.HideSelection = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccountManager.styOddRow
        object tvLinkedParentChild: TcxGridDBColumn
          Caption = 'Parent Child'
          DataBinding.FieldName = 'ParentChild'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 46
        end
        object tvLinkedJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvLinkedContractorID: TcxGridDBColumn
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
        object tvLinkedDesignerID: TcxGridDBColumn
          Caption = 'Designer ID'
          DataBinding.FieldName = 'DesignerID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvLinkedArchitectID: TcxGridDBColumn
          Caption = 'Architect ID'
          DataBinding.FieldName = 'ArchitectID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvLinkedJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object tvLinkedPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 37
        end
        object tvLinkedContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 160
        end
        object tvLinkedDesigner: TcxGridDBColumn
          DataBinding.FieldName = 'Designer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvLinkedArcitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'Arcitect'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvLinkedJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvLinkedJob_Location: TcxGridDBColumn
          Caption = 'City'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 98
        end
        object tvLinkedStreet_Num: TcxGridDBColumn
          Caption = 'Str#'
          DataBinding.FieldName = 'Street_Num'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvLinkedStreet_Name: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'Street_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Content = dmAccountManager.styBold
          Width = 135
        end
        object tvLinkedSales_Initial: TcxGridDBColumn
          Caption = 'Cab. Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvLinkedCustomerJobStatus: TcxGridDBColumn
          Caption = 'Contractor Job Status'
          DataBinding.FieldName = 'CustomerJobStatus'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvLinkedCustomerJobStatusStylesGetContentStyle
          Width = 89
        end
        object tvLinkedDescription: TcxGridDBColumn
          Caption = 'Cab. Job Scope'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvLinkedLoginDate: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LoginDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvLinkedLoginBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoginBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedCabBidDate: TcxGridDBColumn
          Caption = 'Cab Bid Date'
          DataBinding.FieldName = 'CabBidDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvLinkedCabBidAmount: TcxGridDBColumn
          Caption = 'Cab Bid Amount'
          DataBinding.FieldName = 'CabBidAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvLinkedCabBidLF: TcxGridDBColumn
          Caption = 'Cab Bid LF'
          DataBinding.FieldName = 'CabBidLF'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedCabinetJobStage: TcxGridDBColumn
          Caption = 'Cabinet Stage'
          DataBinding.FieldName = 'CabinetJobStage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvLinkedCabinetJobStageStylesGetContentStyle
          Width = 90
        end
        object tvLinkedLinkID: TcxGridDBColumn
          Caption = 'Link ID'
          DataBinding.FieldName = 'LinkID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvLinkedLinkedBy: TcxGridDBColumn
          Caption = 'Login Dup By'
          DataBinding.FieldName = 'LinkedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedLinkedDate: TcxGridDBColumn
          Caption = 'Login Dup Date'
          DataBinding.FieldName = 'LinkedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
      end
      object lvLinked: TcxGridLevel
        GridView = tvLinked
      end
    end
  end
  object qryLinked: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'SELECT '#13#10#9#39'0'#39' AS ParentChild'#13#10#9',JD.' +
      'ID AS JobID'#13#10#9',JD.ContractorID'#13#10#9',JD.ArchitectID'#13#10#9',JD.DesignerI' +
      'D'#13#10#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name AS Contractor'#13#10#9',D.Name AS' +
      ' Designer'#13#10#9',A.Name As Arcitect'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Locatio' +
      'n'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',JD.Sales_Initial'#13#10#9',CT' +
      'L.CustomerJobStatus'#13#10#9',JD.Description'#13#10#9',CTL.loggedin AS LoginDa' +
      'te'#13#10#9',CTL.LoggedInBy AS LoginBy'#13#10#9',CTL.bidsubmitted AS CabBidDat' +
      'e'#13#10#9',CTL.bidamount AS CabBidAmount'#13#10#9',CTL.LFbid AS CabBidLF'#13#10#9',C' +
      'S.CabinetJobStage'#13#10#9',LJ.LinkID'#13#10#9',LJ.LinkedBy'#13#10#9',LJ.LinkedDate'#13#10 +
      'FROM PCJobData JD'#13#10#9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID' +
      #13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUT' +
      'ER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN' +
      ' Contractor A ON A.ID = JD.ArchitectID'#13#10#9'LEFT OUTER JOIN Contrac' +
      'tor D ON D.ID = JD.DesignerID'#13#10#9'LEFT OUTER JOIN LinkedJobs LJ ON' +
      ' LJ.JobID = JD.ID'#13#10'WHERE JD.ID = @JOBID'#13#10#13#10'UNION ALL'#13#10'SELECT '#13#10#9 +
      #39'1'#39' AS ParentChild'#13#10#9',JD.ID AS JobID'#13#10#9',JD.ContractorID'#13#10#9',JD.Ar' +
      'chitectID'#13#10#9',JD.DesignerID'#13#10#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name A' +
      'S Contractor'#13#10#9',D.Name AS Designer'#13#10#9',A.Name As Arcitect'#13#10#9',JD.J' +
      'ob_Name'#13#10#9',JD.Job_Location'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13 +
      #10#9',JD.Sales_Initial'#13#10#9',CTL.CustomerJobStatus'#13#10#9',JD.Description'#13#10 +
      #9',CTL.loggedin AS LoginDate'#13#10#9',CTL.LoggedInBy AS LoginBy'#13#10#9',CTL.' +
      'bidsubmitted AS CabBidDate'#13#10#9',CTL.bidamount AS CabBidAmount'#13#10#9',C' +
      'TL.LFbid AS CabBidLF'#13#10#9',CS.CabinetJobStage'#13#10#9',LJ.LinkID'#13#10#9',LJ.Li' +
      'nkedBy'#13#10#9',LJ.LinkedDate'#13#10'FROM (SELECT JobID '#13#10#9'  FROM LinkedJobs' +
      #13#10#9'  WHERE LinkID IN (SELECT LinkID FROM LinkedJobs WHERE JobID ' +
      '= @JOBID)) LT'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = LT.JobID'#13#10#9'IN' +
      'NER JOIN vCabinetStage CS ON CS.ID = JD.ID'#13#10#9'INNER JOIN customte' +
      'amlog CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN Contractor C O' +
      'N C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN Contractor A ON A.ID ' +
      '= JD.ArchitectID'#13#10#9'LEFT OUTER JOIN Contractor D ON D.ID = JD.Des' +
      'ignerID'#13#10#9'LEFT OUTER JOIN BidCloseDetail CD ON CD.ID = CTL.Close' +
      '_Detail_ID'#13#10#9'LEFT OUTER JOIN AccountManagers AM ON AM.ID = JD.Ac' +
      'countManagerID'#13#10#9'LEFT OUTER JOIN LinkedJobs LJ ON LJ.JobID = JD.' +
      'ID'#13#10'WHERE LT.JobID <> @JOBID'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = 6
        Value = 399567
      end>
    Left = 52
    Top = 185
  end
  object dsLinked: TDataSource
    DataSet = qryLinked
    Left = 108
    Top = 185
  end
end
