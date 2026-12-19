object frmFindPurchaseOrder: TfrmFindPurchaseOrder
  Left = 392
  Top = 253
  Caption = 'Find PO'
  ClientHeight = 455
  ClientWidth = 1271
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  Scaled = False
  OnClose = FormClose
  TextHeight = 16
  object pnlButton: TPanel
    Left = 0
    Top = 414
    Width = 1271
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    DesignSize = (
      1271
      41)
    object btnOk: TButton
      Left = 1076
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Ok'
      Default = True
      Enabled = False
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOkClick
    end
    object btnCancel: TButton
      Left = 1172
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object pnlBody: TPanel
    Left = 0
    Top = 41
    Width = 1271
    Height = 373
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 1269
      Height = 371
      Align = alClient
      TabOrder = 0
      LookAndFeel.NativeStyle = False
      LookAndFeel.ScrollMode = scmDefault
      object tv: TcxGridDBTableView
        OnDblClick = tvDblClick
        FindPanel.Behavior = fcbSearch
        FindPanel.DisplayMode = fpdmAlways
        OnEditing = tvEditing
        DataController.DataSource = dsPO
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'PO_Num'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'MTO'
            Column = tvPONumMain
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPurchaseOrders.styOddRow
        object tvPO_Num: TcxGridDBColumn
          Caption = 'PO ID'
          DataBinding.FieldName = 'PO_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPONumMain: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'PONumMain'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvSplitNumber: TcxGridDBColumn
          Caption = 'Part'
          DataBinding.FieldName = 'SplitNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object tvJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobNumPart: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNumPart'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvProductLineID: TcxGridDBColumn
          Caption = 'Product Line ID'
          DataBinding.FieldName = 'ProductLineID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductLineStylesGetContentStyle
          Width = 85
        end
        object tvVendor: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvDescription: TcxGridDBColumn
          Caption = 'PO Description'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPOType: TcxGridDBColumn
          Caption = 'PDS / MTO / Inv.'
          DataBinding.FieldName = 'POType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvOrderReference: TcxGridDBColumn
          Caption = 'Order Reference'
          DataBinding.FieldName = 'OrderReference'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvJobFolderLink: TcxGridDBColumn
          Caption = 'Job Folder Link'
          DataBinding.FieldName = 'JobFolderLink'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1271
    Height = 41
    Align = alTop
    TabOrder = 2
    object Label2: TLabel
      Left = 20
      Top = 12
      Width = 43
      Height = 16
      Caption = 'Search'
    end
    object Label1: TLabel
      Left = 328
      Top = 12
      Width = 280
      Height = 16
      Caption = '(Job#, PO#, Order Ref, PO Description, Vendor)'
    end
    object edtPO: TEdit
      Left = 69
      Top = 9
      Width = 185
      Height = 24
      TabOrder = 0
      OnEnter = edtPOEnter
      OnExit = edtPOExit
      OnKeyDown = edtPOKeyDown
    end
  end
  object qryPO: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SEARCH VARCHAR(20) = :SEARCH'#13#10'SET @SEARCH = '#39'%'#39'+@SEARCH' +
      '+'#39'%'#39#13#10#13#10'SELECT'#13#10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE' +
      ' WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE ' +
      'CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',' +
      'JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Contractor'#13#10#9',JD.JobFolderL' +
      'ink'#13#10#9',PO.PO_Num'#13#10#9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'#13 +
      #10#9',PO.SplitNumber'#13#10#9',PO.ProductLineID'#13#10#9',PL.ProductLine'#13#10#9',PO.Ve' +
      'ndor'#13#10#9',PO.Description'#13#10#9',PO.POType'#13#10#9',PO.OrderReference'#13#10'FROM _' +
      'MTO_PurchaseOrders PO'#13#10#9'LEFT OUTER JOIN dbo.PCJobData AS JD ON J' +
      'D.ID = PO.JobID'#13#10#9'LEFT OUTER JOIN ProductLine PL ON PL.ID = PO.P' +
      'roductLineID'#13#10'WHERE (CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.Job' +
      'Num AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.P' +
      'art END)  LIKE @SEARCH '#13#10#9'OR PO.PO_Num LIKE @SEARCH'#13#10#9'OR PO.Orde' +
      'rReference LIKE @SEARCH'#13#10#9'OR PO.Description LIKE @SEARCH'#13#10#9'OR PO' +
      '.Vendor LIKE @SEARCH'#13#10#13#10
    Parameters = <
      item
        Name = 'SEARCH'
        DataType = ftString
        Size = 20
        Value = '9999'
      end>
    Left = 224
    Top = 104
  end
  object dsPO: TDataSource
    DataSet = qryPO
    Left = 224
    Top = 160
  end
  object srProductLines: TcxStyleRepository
    Left = 448
    Top = 176
    PixelsPerInch = 96
    object styDesignService: TcxStyle
      AssignedValues = [svColor]
      Color = 12106214
    end
    object styCabinets: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object stySolidSurface: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styFloor: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
    object styAccountManager: TcxStyle
      AssignedValues = [svColor]
      Color = 4774911
    end
    object styAdmin: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 33603839
    end
  end
end
