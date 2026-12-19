object frmLinkedJobs: TfrmLinkedJobs
  Left = 0
  Top = 0
  Caption = 'Linked Jobs'
  ClientHeight = 641
  ClientWidth = 1465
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1465
    Height = 40
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1051
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 1463
      Height = 40
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmContactMgr.imgLstButtonGlyphs
      ParentColor = False
      TabOrder = 0
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 1049
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = cxJobLink
      end
      object btnReset: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = cxJobLink
      end
      object ToolButton4: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 98
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 139
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 180
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton9: TToolButton
        Left = 221
        Top = 0
        Width = 8
        Caption = 'ToolButton9'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object bntCollapse: TPCTCollapseAll
        Left = 229
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = cxJobLink
      end
      object btnExpand: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = cxJobLink
      end
    end
  end
  object pnlMain: TJvCaptionPanel
    Left = 0
    Top = 40
    Width = 1465
    Height = 601
    Align = alClient
    Buttons = []
    Caption = 'Jobs Linked to - '
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 63
    ExplicitWidth = 1017
    ExplicitHeight = 562
    object cxJobLink: TcxGrid
      Left = 1
      Top = 25
      Width = 1449
      Height = 561
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 16
      ExplicitTop = 32
      ExplicitWidth = 969
      ExplicitHeight = 513
      object tvJobLink: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsJobs
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvJobLinkJobNumPart
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmContactMgr.styOddRow
        OnCustomDrawColumnHeader = tvJobLinkCustomDrawColumnHeader
        object tvJobLinkJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 48
        end
        object tvJobLinkJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobLinkPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 29
        end
        object tvJobLinkJobNumPart: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNumPart'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobLinkJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvJobLinkContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 59
        end
        object tvJobLinkContractorName: TcxGridDBColumn
          Caption = 'Job Contractor Name'
          DataBinding.FieldName = 'ContractorName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvJobLinkRole_Buyer: TcxGridDBColumn
          Caption = 'Role Buyer ID'
          DataBinding.FieldName = 'Role_Buyer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobLinkSales_Initial: TcxGridDBColumn
          Caption = 'Sales Initial'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvJobLinkContractorRoleName: TcxGridDBColumn
          Caption = 'Contractor Name'
          DataBinding.FieldName = 'ContractorRoleName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobLinkBuyerName: TcxGridDBColumn
          Caption = 'Buyer Name'
          DataBinding.FieldName = 'BuyerName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobLinkRole_Contractor: TcxGridDBColumn
          Caption = 'Role Contractor ID'
          DataBinding.FieldName = 'Role_Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvJobLinkRole_CustomerService: TcxGridDBColumn
          Caption = 'Role Customer Service ID'
          DataBinding.FieldName = 'Role_CustomerService'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobLinkOwnerName: TcxGridDBColumn
          Caption = 'Owner Name'
          DataBinding.FieldName = 'OwnerName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobLinkDesignerName: TcxGridDBColumn
          Caption = 'Designer Name'
          DataBinding.FieldName = 'DesignerName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobLinkJobSuperName: TcxGridDBColumn
          Caption = 'Job Super. Name'
          DataBinding.FieldName = 'JobSuperName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobLinkCusSerName: TcxGridDBColumn
          Caption = 'Customer Service Name'
          DataBinding.FieldName = 'CusSerName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobLinkRole_Designer: TcxGridDBColumn
          Caption = 'Role Designer ID'
          DataBinding.FieldName = 'Role_Designer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobLinkRole_JobSuper: TcxGridDBColumn
          Caption = 'Role JobSuper ID'
          DataBinding.FieldName = 'Role_JobSuper'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobLinkRole_Other: TcxGridDBColumn
          Caption = 'Role Other ID'
          DataBinding.FieldName = 'Role_Other'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobLinkOtherName: TcxGridDBColumn
          Caption = 'Other Name'
          DataBinding.FieldName = 'OtherName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobLinkRole_Owner: TcxGridDBColumn
          Caption = 'Role Owner ID'
          DataBinding.FieldName = 'Role_Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvJobLink: TcxGridLevel
        GridView = tvJobLink
      end
    end
  end
  object qryJobs: TADODataSet
    Connection = dmContactMgr.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @CONTACTID INT = :ContactID' +
      ' '#13#10#13#10'SELECT  '#13#10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE ' +
      'WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE C' +
      'AST(JD.JobNum AS VARCHAR(10)) + '#39'-'#39' + JD.Part END AS JobNumPart'#13 +
      #10#9',JD.Job_Name'#13#10#9',JD.ContractorID, C.Name AS ContractorName'#13#10#9',J' +
      'D.Role_Buyer, BUY.Name AS BuyerName'#13#10#9',JD.Role_Contractor, CON.N' +
      'ame AS ContractorRoleName'#13#10#9',JD.Role_CustomerService, CUS.Name A' +
      'S CusSerName'#13#10#9',JD.Role_Designer, DSG.Name AS DesignerName'#13#10#9',JD' +
      '.Role_JobSuper, JBS.Name AS JobSuperName'#13#10#9',JD.Role_Other, OTH.N' +
      'ame AS OtherName'#13#10#9',JD.Role_Owner, OWN.Name As OwnerName'#13#10#9',JD.S' +
      'ales_Initial'#13#10'FROM PCJobData JD '#13#10#9'LEFT OUTER JOIN Contractor C ' +
      'ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN Leads_Contacts BUY O' +
      'N BUY.ID = JD.Role_Buyer'#13#10#9'LEFT OUTER JOIN Leads_Contacts CON ON' +
      ' CON.ID = JD.Role_Contractor'#13#10#9'LEFT OUTER JOIN Leads_Contacts CU' +
      'S ON CUS.ID = JD.Role_CustomerService'#13#10#9'LEFT OUTER JOIN Leads_Co' +
      'ntacts DSG ON DSG.ID = JD.Role_Designer'#13#10#9'LEFT OUTER JOIN Leads_' +
      'Contacts JBS ON JBS.ID = JD.Role_JobSuper'#13#10#9'LEFT OUTER JOIN Lead' +
      's_Contacts OTH ON OTH.ID = JD.Role_Other'#13#10#9'LEFT OUTER JOIN Leads' +
      '_Contacts OWN ON OWN.ID = JD.Role_Owner'#13#10'WHERE JD.ID = @JOBID'#13#10#9 +
      'OR JD.Role_Buyer = @CONTACTID'#13#10#9'OR JD.Role_Contractor = @CONTACT' +
      'ID'#13#10#9'OR JD.Role_CustomerService = @CONTACTID'#13#10#9'OR JD.Role_Design' +
      'er = @CONTACTID'#13#10#9'OR JD.Role_JobSuper = @CONTACTID'#13#10#9'OR JD.Role_' +
      'Other = @CONTACTID'#13#10#9'OR JD.Role_Owner = @CONTACTID'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 0
      end
      item
        Name = 'ContactID'
        DataType = ftInteger
        Size = -1
        Value = 19418
      end>
    Left = 184
    Top = 215
  end
  object dsJobs: TDataSource
    DataSet = qryJobs
    Left = 184
    Top = 271
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 408
    Top = 216
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxJobLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -16
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageHeader.LeftTitle.Strings = (
        'Jobs Linked to Contact')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 43808.476090023150000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
