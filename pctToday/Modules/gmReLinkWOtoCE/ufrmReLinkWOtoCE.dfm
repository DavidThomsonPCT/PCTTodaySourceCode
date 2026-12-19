inherited frmRelinkWOtoCE: TfrmRelinkWOtoCE
  Left = 2104
  Top = 53
  Caption = 'Relink WO to CE'
  ClientHeight = 824
  ClientWidth = 1701
  Position = poOwnerFormCenter
  ExplicitWidth = 1715
  ExplicitHeight = 864
  TextHeight = 13
  object Splitter1: TSplitter [0]
    Left = 0
    Top = 433
    Width = 1701
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitLeft = -599
    ExplicitWidth = 1687
  end
  object Splitter2: TSplitter [1]
    Left = 888
    Top = 436
    Height = 369
    ExplicitLeft = 680
    ExplicitTop = 248
    ExplicitHeight = 100
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 805
    Width = 1701
    ExplicitTop = 736
    ExplicitWidth = 1084
  end
  object grdReLinkWOtoCEGridFD: TcxGrid [3]
    Left = 344
    Top = 559
    Width = 264
    Height = 172
    TabOrder = 1
    object tvReLinkWOtoCEGridFD: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvReLinkWOtoCEGridFDEditing
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
        end
        item
          Format = ',0'
          Kind = skSum
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmReLinkWOtoCE.styOddRow
      OnCustomDrawColumnHeader = tvReLinkWOtoCEGridFDCustomDrawColumnHeader
    end
    object lvReLinkWOtoCEGridFD: TcxGridLevel
      GridView = tvReLinkWOtoCEGridFD
    end
  end
  object pnlToolBar: TPanel [4]
    Left = 0
    Top = 0
    Width = 1701
    Height = 41
    Align = alTop
    TabOrder = 2
    Visible = False
    ExplicitWidth = 1084
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmReLinkWOtoCE.ButtonImageList
      TabOrder = 0
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [5]
    Left = 0
    Top = 41
    Width = 1701
    Height = 392
    Align = alTop
    Buttons = []
    Caption = 'UnLinked Work Orders'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 1084
    object grdMiss: TcxGrid
      Left = 1
      Top = 24
      Width = 1693
      Height = 361
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1076
      object tvMiss: TcxGridDBTableView
        PopupMenu = PopupMenu1
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvMissEditing
        DataController.DataSource = dsMissing
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvMisswonum
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = styOdd
        object tvMissID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMisswonum: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'wonum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvMisswoJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'woJobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 61
        end
        object tvMissjobnum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'jobnum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 56
        end
        object tvMisspart: TcxGridDBColumn
          Caption = 'Part'
          DataBinding.FieldName = 'part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object tvMisswodescription: TcxGridDBColumn
          Caption = 'WO Description'
          DataBinding.FieldName = 'wodescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 465
        end
        object tvMisswocomments: TcxGridDBColumn
          Caption = 'WO Comments'
          DataBinding.FieldName = 'wocomments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 368
        end
        object tvMissworeasons: TcxGridDBColumn
          Caption = 'WO Reason'
          DataBinding.FieldName = 'woreasons'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 188
        end
        object tvMisswoclass: TcxGridDBColumn
          Caption = 'Class'
          DataBinding.FieldName = 'woclass'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMisswologgedin: TcxGridDBColumn
          Caption = 'Logged In'
          DataBinding.FieldName = 'wologgedin'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 94
        end
        object tvMissQty: TcxGridDBColumn
          DataBinding.FieldName = 'Qty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
        end
        object tvMissErrorCount: TcxGridDBColumn
          Caption = 'Error Count'
          DataBinding.FieldName = 'ErrorCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
        end
        object tvMissWOErrorCount: TcxGridDBColumn
          Caption = 'WO Error Count'
          DataBinding.FieldName = 'WOErrorCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
        end
        object tvMisswoRegion: TcxGridDBColumn
          Caption = 'Region'
          DataBinding.FieldName = 'woRegion'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvMiss: TcxGridLevel
        GridView = tvMiss
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [6]
    Left = 0
    Top = 436
    Width = 888
    Height = 369
    Align = alLeft
    Buttons = []
    Caption = 'Work Order'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    ExplicitHeight = 300
    object grdWO: TcxGrid
      Left = 1
      Top = 24
      Width = 880
      Height = 338
      Align = alClient
      TabOrder = 0
      ExplicitHeight = 269
      object tvWO: TcxGridDBTableView
        PopupMenu = PopupMenu2
        OnDblClick = tvWODblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvMissEditing
        DataController.DataSource = dsWO
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.CellSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = styOdd
        object tvWOID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 56
        end
        object tvWOwonum: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'wonum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 56
        end
        object tvWOjobnum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'jobnum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOpart: TcxGridDBColumn
          Caption = 'Part'
          DataBinding.FieldName = 'part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOwoJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'woJobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOwodescription: TcxGridDBColumn
          Caption = 'Description'
          DataBinding.FieldName = 'wodescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 435
        end
        object tvWOwocomments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'wocomments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 236
        end
        object tvWOworeasons: TcxGridDBColumn
          Caption = 'Reason'
          DataBinding.FieldName = 'woreasons'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOwoclass: TcxGridDBColumn
          Caption = 'Class'
          DataBinding.FieldName = 'woclass'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOwologgedin: TcxGridDBColumn
          Caption = 'Logged In'
          DataBinding.FieldName = 'wologgedin'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvWOwoRegion: TcxGridDBColumn
          Caption = 'Region'
          DataBinding.FieldName = 'woRegion'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvWO: TcxGridLevel
        GridView = tvWO
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel [7]
    Left = 891
    Top = 436
    Width = 810
    Height = 369
    Align = alClient
    Buttons = []
    Caption = 'Company Errors'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    ExplicitWidth = 193
    ExplicitHeight = 300
    object grdErrors: TcxGrid
      Left = 1
      Top = 24
      Width = 802
      Height = 338
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 185
      ExplicitHeight = 269
      object tvErrors: TcxGridDBTableView
        PopupMenu = PopupMenu3
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvMissEditing
        DataController.DataSource = dsErrors
        DataController.KeyFieldNames = 'ErrorID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.CellSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = styOdd
        object tvErrorsErrorID: TcxGridDBColumn
          DataBinding.FieldName = 'ErrorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvErrorsJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvErrorsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 43
        end
        object tvErrorsWONum: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'WONum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvErrorspcJobDataID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'pcJobDataID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvErrorsLoginDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoginDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvErrorsLoginDateStylesGetContentStyle
          Width = 75
        end
        object tvErrorsSubDeptCompleteDate: TcxGridDBColumn
          DataBinding.FieldName = 'SubDeptCompleteDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvErrorsSubDeptCompleteBy: TcxGridDBColumn
          DataBinding.FieldName = 'SubDeptCompleteBy'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvErrorsMainDept: TcxGridDBColumn
          DataBinding.FieldName = 'MainDept'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvErrorsSubDept: TcxGridDBColumn
          DataBinding.FieldName = 'SubDept'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvErrorsMainError: TcxGridDBColumn
          DataBinding.FieldName = 'MainError'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvErrorsLastChangeBy: TcxGridDBColumn
          DataBinding.FieldName = 'LastChangeBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvErrorsLastChangeDate: TcxGridDBColumn
          DataBinding.FieldName = 'LastChangeDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvErrorsQuantity: TcxGridDBColumn
          DataBinding.FieldName = 'Quantity'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvErrorsErrorComments: TcxGridDBColumn
          DataBinding.FieldName = 'ErrorComments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 407
        end
        object tvErrorswoRegion: TcxGridDBColumn
          Caption = 'Region'
          DataBinding.FieldName = 'woRegion'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvErrors: TcxGridLevel
        GridView = tvErrors
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 346
    Top = 108
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 383
    Top = 108
  end
  inherited tmrCheckUpdate: TTimer
    Left = 310
    Top = 108
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 419
    Top = 108
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 456
    Top = 108
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdReLinkWOtoCEGridFD
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45286.614756504630000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 224
    Top = 200
  end
  object qryMissing: TFDQuery
    Connection = dmReLinkWOtoCE.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'WO.ID'
      #9',WO.wonum'
      #9',WO.jobnum'
      #9',WO.part'
      #9',WO.woJobID'
      #9',WO.wodescription'
      #9',WO.wocomments'
      #9',WO.woreasons'
      #9',WO.woclass'
      #9',WO.wologgedin'
      #9',WO.woRegion'
      
        #9',(SELECT SUM(Quantity) FROM workorder_instructions WI WHERE WI.' +
        'wonum = WO.wonum) AS Qty'
      
        #9',(SELECT COUNT(*) FROM CompanyErrors CE WHERE CE.pcJobDataID = ' +
        'WO.woJobID) AS ErrorCount'
      
        #9',(SELECT COUNT(*) FROM CompanyErrors CE WHERE CE.Wonum = WO.won' +
        'um) AS WOErrorCount'
      'FROM workorder WO'
      'WHERE wo.woclass = '#39'CE'#39
      #9'AND wo.wologgedin BETWEEN '#39'01/01/2021'#39' and '#39'12/31/2023'#39
      #9'AND wo.woCancel IS NULL'
      'ORDER BY WO.wonum DESC')
    Left = 832
    Top = 112
  end
  object dsMissing: TDataSource
    DataSet = qryMissing
    Left = 832
    Top = 144
  end
  object PopupMenu1: TPopupMenu
    Left = 688
    Top = 144
    object ExportToExcel1: TMenuItem
      Caption = 'Export To Excel'
      OnClick = ExportToExcel1Click
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 944
    Top = 244
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styRed: TcxStyle
      AssignedValues = [svColor]
      Color = clRed
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 688
    Top = 200
    object MenuItem1: TMenuItem
      Caption = 'Export To Excel'
      OnClick = MenuItem1Click
    end
  end
  object PopupMenu3: TPopupMenu
    Left = 688
    Top = 256
    object MenuItem2: TMenuItem
      Caption = 'Export To Excel'
      OnClick = MenuItem2Click
    end
  end
  object updError: TFDCommand
    Connection = dmReLinkWOtoCE.conMPCS
    CommandText.Strings = (
      'UPDATE CompanyErrors SET Wonum = :WONUm WHERE ErrorID = :ErrorID')
    ParamData = <
      item
        Name = 'WONUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ERRORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 848
    Top = 360
  end
  object qryWO: TFDQuery
    MasterSource = dsMissing
    MasterFields = 'wonum'
    Connection = dmReLinkWOtoCE.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'WO.ID'
      #9',WO.wonum'
      #9',WO.jobnum'
      #9',WO.part'
      #9',WO.woJobID'
      #9',WO.wodescription'
      #9',WO.wocomments'
      #9',WO.woreasons'
      #9',WO.woclass'
      #9',CONVERT(VARCHAR(10),WO.wologgedin, 101) AS wologgedin'
      #9',WO.woCancel'
      #9',WO.woRegion'
      'FROM workorder WO'
      'WHERE wo.wonum = :wonum AND wo.woclass = '#39'CE'#39
      #9'AND WO.woCancel IS NULL'
      '')
    Left = 376
    Top = 528
    ParamData = <
      item
        Name = 'WONUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsWO: TDataSource
    DataSet = qryWO
    Left = 368
    Top = 584
  end
  object qryErrors: TFDQuery
    IndexFieldNames = 'pcJobDataID'
    MasterSource = dsWO
    MasterFields = 'woJobID'
    Connection = dmReLinkWOtoCE.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'CE.ErrorID'
      #9',CE.JobNum'
      #9',CE.Part'
      #9',CE.WONum'
      #9',CE.pcJobDataID'
      #9',CONVERT(VARCHAR(10),CE.LoginDate,101) As LoginDate'
      #9',CE.SubDeptCompleteDate'
      #9',CE.SubDeptCompleteBy'
      #9',CE.MainDept'
      #9',CE.SubDept'
      #9',CE.MainError'
      #9',CE.LastChangeBy'
      #9',CE.LastChangeDate'
      #9',CE.Quantity'
      #9',CE.ErrorComments'
      #9',CE.woRegion'
      'FROM CompanyErrors CE'
      'WHERE CE.pcJobDataID = :woJobID'
      '')
    Left = 992
    Top = 560
    ParamData = <
      item
        Name = 'WOJOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsErrors: TDataSource
    DataSet = qryErrors
    Left = 992
    Top = 608
  end
end
