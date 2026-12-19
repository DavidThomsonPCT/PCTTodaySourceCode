object frmProjectPCOs: TfrmProjectPCOs
  Left = 0
  Top = 0
  Caption = 'Project PCOs'
  ClientHeight = 748
  ClientWidth = 1828
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1828
    Height = 88
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Project Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 22
      Top = 24
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 98
    end
    object cxLabel3: TcxLabel
      Left = 57
      Top = 53
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 98
    end
    object edtBuilder: TcxDBTextEdit
      Left = 104
      Top = 52
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsProject
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 300
    end
    object edtProjectName: TcxDBTextEdit
      Left = 104
      Top = 23
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProject
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 300
    end
    object btnNewPCO: TButton
      Left = 608
      Top = 22
      Width = 120
      Height = 25
      Caption = 'Create New PCO'
      TabOrder = 4
      OnClick = btnNewPCOClick
    end
    object btnViewLots: TButton
      Left = 608
      Top = 53
      Width = 120
      Height = 25
      Caption = 'View Lots'
      TabOrder = 5
      OnClick = btnViewLotsClick
    end
    object btnProjectSetup: TButton
      Left = 472
      Top = 22
      Width = 120
      Height = 25
      Caption = 'Project Setup'
      TabOrder = 6
      OnClick = btnProjectSetupClick
    end
    object btnProjectFolderLink: TButton
      Left = 472
      Top = 53
      Width = 120
      Height = 25
      Caption = 'Project Folder Link'
      TabOrder = 7
      OnClick = btnProjectFolderLinkClick
    end
  end
  object grdPCOs: TcxGrid
    Left = 0
    Top = 88
    Width = 1828
    Height = 660
    Align = alClient
    TabOrder = 1
    object btvPCOS: TcxGridDBBandedTableView
      OnDblClick = btvPCOSDblClick
      OnEditing = btvPCOSEditing
      DataController.DataSource = dsPCOs
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = btvPCOSPCONumber
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = btvPCOSCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'PCO'
          Width = 607
        end
        item
          Caption = 'Building & Merchandising'
          Width = 645
        end
        item
          Caption = 'Order Processing'
          Width = 186
        end
        item
          Caption = 'Master Cabinet Files'
          Width = 150
        end
        item
          Caption = 'Field Measure & Scheduling'
          Width = 163
        end>
      object btvPCOSProjectID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvPCOSPCOID: TcxGridDBBandedColumn
        Caption = 'PCO ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvPCOSPCONumber: TcxGridDBBandedColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvPCOSRequestDate: TcxGridDBBandedColumn
        Caption = 'Request Date'
        DataBinding.FieldName = 'RequestDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvPCOSRequestCompleteDate: TcxGridDBBandedColumn
        Caption = 'Request Complete Date'
        DataBinding.FieldName = 'RequestCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvPCOSDescription: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 405
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvPCOSContractAddendum: TcxGridDBBandedColumn
        Caption = 'Base House Contract'
        DataBinding.FieldName = 'ContractAddendum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 89
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvPCOSOprionsPricing: TcxGridDBBandedColumn
        Caption = 'Options Pricing'
        DataBinding.FieldName = 'OptionsPricing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 89
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvPCOSApprovedDrawings: TcxGridDBBandedColumn
        Caption = 'Base House Drawings'
        DataBinding.FieldName = 'ApprovedDrawings'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 89
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvPCOSMerchandisingDrawings: TcxGridDBBandedColumn
        Caption = 'Merchandising Drawings'
        DataBinding.FieldName = 'MerchandisingDrawings'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 89
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvPCOSAPCSpecifications: TcxGridDBBandedColumn
        Caption = 'APC Specifications'
        DataBinding.FieldName = 'APCSpecifications'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 91
        Position.BandIndex = 1
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvPCOSBuyerOptionsProgram: TcxGridDBBandedColumn
        Caption = 'Buyer Options Catalog'
        DataBinding.FieldName = 'BuyerOptionsProgram'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvPCOSMasterCabinetFile: TcxGridDBBandedColumn
        Caption = 'Master Cabinet File'
        DataBinding.FieldName = 'MasterCabinetFile'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvPCOSMasterContract: TcxGridDBBandedColumn
        Caption = 'Master Contract'
        DataBinding.FieldName = 'MasterContract'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvPCOSFieldMeasureBooks: TcxGridDBBandedColumn
        Caption = 'Field Measure Books'
        DataBinding.FieldName = 'FieldMeasureBooks'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvPCOSLotsAffected: TcxGridDBBandedColumn
        Caption = 'Lots Affected'
        DataBinding.FieldName = 'LotsAffected'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
    end
    object lvPCOs: TcxGridLevel
      GridView = btvPCOS
    end
  end
  object dsPCOs: TDataSource
    DataSet = qryPCOs
    Left = 120
    Top = 192
  end
  object dsProject: TDataSource
    DataSet = qryProject
    Left = 240
    Top = 183
  end
  object qryProject: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT PP.ID'#13#10#9',PP.ProjectName'#13#10#9',PP.ProjectFolderLink'#13#10#9',C.Name' +
      ' AS Builder'#13#10'FROM ProductProjects PP '#13#10#9'LEFT OUTER JOIN Contract' +
      'or C ON C.ID = PP.BuilderID'#13#10'WHERE PP.ID = :ProjectID'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 33
      end>
    Left = 208
    Top = 184
  end
  object qryPCOs: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' P.ID'#13#10#9',P.PCONumber'#13#10#9',P.RequestDate'#13#10#9',P.RequestComp' +
      'leteDate'#13#10#9',P.CompleteDate'#13#10#9',P.Description'#13#10#9',P.LotsAffected'#13#10#9 +
      ',PP.ID AS ProjectID'#13#10#9',PP.ProjectName'#13#10#9',C.Name AS BuilderName'#13#10 +
      #9',CA.Addendum AS ContractAddendum'#13#10#9',OP.Version AS OptionsPricin' +
      'g'#13#10#9',AD.[Version] AS ApprovedDrawings'#13#10#9',CS.Revision AS APCSpeci' +
      'fications'#13#10#9',AP.DeltaNumber AS ArchitecturalPlan'#13#10#9',H.BiddingMer' +
      'chandisingApprovedDate'#13#10#9',H.BiddingMerchandisingApprovedBy'#13#10#9',MO' +
      '.Revision AS ManagedOptionsProgram'#13#10#9',BC.Revision AS BuilderCutO' +
      'ffs'#13#10#9',BO.Revision AS BuyerOptionsProgram'#13#10#9',H.CustomerSelection' +
      'sApprovedDate'#13#10#9',H.CustomerSelectionsApprovedBy'#13#10#9',S.Revision AS' +
      ' Selector'#13#10#9',BS.Revision AS BillingSheet'#13#10#9',H.SelectionsProcessi' +
      'ngDate'#13#10#9',H.SelectionsProcessingBy'#13#10#9',CF.[Version] AS MasterCabi' +
      'netFile'#13#10#9',H.MasterCabinetFilesApprovedDate'#13#10#9',H.MasterCabinetFi' +
      'lesApprovedBy'#13#10#9',MC.Revision AS MasterContract'#13#10#9',APC.Revision A' +
      'S AppliancePlumbingCounters'#13#10#9',H.OrderProcessingDate'#13#10#9',H.OrderP' +
      'rocessingBy'#13#10#9',FM.Revision AS FieldMeasureBooks'#13#10#9',H.FieldMeasur' +
      'eBooksDate'#13#10#9',H.FieldMeasureBooksBy'#13#10#9',MR.[Version] AS Merchandi' +
      'singDrawings'#13#10'FROM PCOs P'#13#10#9'LEFT OUTER JOIN ProductProjects PP O' +
      'N PP.ID = P.ProjectID'#13#10#9'LEFT OUTER JOIN PCOProjectStakeHolders H' +
      ' ON P.ID = H.PCOID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = PP.B' +
      'uilderID'#13#10#9'LEFT OUTER JOIN ProjectContractAddendum CA ON CA.ID =' +
      ' H.ContractAddendumID'#13#10#9'LEFT OUTER JOIN ProjectOptionsPricingPro' +
      'gram OP ON OP.ID = H.OptionsPricingID'#13#10#9'LEFT OUTER JOIN ProjectA' +
      'pprovedDrawings AD ON AD.ID = H.ApprovedDrawingsID'#13#10#9'LEFT OUTER ' +
      'JOIN ProjectAPCSpecifications CS ON CS.ID = H.APCSpecificationsI' +
      'D'#13#10#9'LEFT OUTER JOIN ProjectArchitecturalPlan AP ON AP.ID = H.Arc' +
      'hitecturalPlanID'#13#10#9'LEFT OUTER JOIN ProjectManagedOptionsProgram ' +
      'MO ON MO.ID = H.ManagedOptionsProgramID'#13#10#9'LEFT OUTER JOIN Projec' +
      'tBuilderCutOffs BC ON BC.ID = H.BuilderCutOffsID'#13#10#9'LEFT OUTER JO' +
      'IN ProjectBuyerOptionsProgram BO ON BO.ID = H.BuyerOptionsProgra' +
      'mID'#13#10#9'LEFT OUTER JOIN ProjectSelector S ON S.ID = H.SelectorID'#13#10 +
      #9'LEFT OUTER JOIN ProjectBillingSheet BS ON BS.ID = H.BillingShee' +
      'tID'#13#10#9'LEFT OUTER JOIN ProjectMasterCabinetFile CF ON CF.ID = H.M' +
      'asterCabinetFileID'#13#10#9'LEFT OUTER JOIN ProjectMasterContract MC ON' +
      ' MC.ID = H.MasterContractID'#13#10#9'LEFT OUTER JOIN ProjectAppliancePl' +
      'umbingCounters APC ON APC.ID = H.AppliancePlumbingCountersID'#13#10#9'L' +
      'EFT OUTER JOIN ProjectFieldMeasureBooks FM ON FM.ID = H.FieldMea' +
      'sureBooksID'#13#10#9'LEFT OUTER JOIN ProjectMerchandisingDrawings MR ON' +
      ' MR.ID = H.MerchandisingDrawingsID'#13#10'WHERE P.ProjectID = :Project' +
      'ID'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 33
      end>
    Left = 88
    Top = 192
  end
  object JvCreateProcess1: TJvCreateProcess
    Left = 96
    Top = 256
  end
end
