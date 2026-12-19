inherited frmSearchResultsForm: TfrmSearchResultsForm
  Left = 1986
  Top = 214
  Caption = 'Custom Apps for Job #'
  ClientHeight = 676
  ClientWidth = 1555
  Position = poMainFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1573
  ExplicitHeight = 717
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 657
    Width = 1555
    ExplicitTop = 657
    ExplicitWidth = 1555
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1555
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmCustomAppsForm.imgList
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTRefreshButton1: TPCTRefreshButton
      Left = 8
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'PCTRefreshButton1'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = grdCustomApps
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdCustomApps
    end
    object ToolButton2: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 98
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 139
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 180
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton3: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 229
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = grdCustomApps
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdCustomApps
    end
    object ToolButton4: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnAddNew: TToolButton
      Left = 319
      Top = 0
      Hint = 'Add a new Custom App...'
      Caption = 'btnAddNew'
      ImageIndex = 15
      OnClick = btnAddNewClick
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [2]
    Left = 0
    Top = 173
    Width = 1555
    Height = 484
    Align = alClient
    Buttons = []
    Caption = ''
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    object grdCustomApps: TcxGrid
      Left = 1
      Top = 24
      Width = 1539
      Height = 445
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvCustomApps: TcxGridDBTableView
        OnDblClick = gvCustomAppsDblClick
        FilterBox.Visible = fvAlways
        OnEditing = gvCustomAppsEditing
        DataController.DataSource = dmCustomAppsForm.dsGrid
        DataController.KeyFieldNames = 'CAID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            Column = gvCustomAppsCAID
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = gvCustomAppsCAID
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmCustomAppsForm.styOddRow
        OnCustomDrawColumnHeader = gvCustomAppsCustomDrawColumnHeader
        object gvCustomAppsCAID: TcxGridDBColumn
          DataBinding.FieldName = 'CAID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 50
        end
        object gvCustomAppsJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvCustomAppsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object gvCustomAppsLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvCustomAppsLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 75
        end
        object gvCustomAppsContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object gvCustomAppsJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvCustomAppsJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvCustomAppsSales_Initial: TcxGridDBColumn
          Caption = 'Sales Initial'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object gvCustomAppsCAMainCat: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'MainCatName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvCustomAppsCASubCat: TcxGridDBColumn
          Caption = 'Sub-Category'
          DataBinding.FieldName = 'SubCatName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvCustomAppsRoomName: TcxGridDBColumn
          Caption = 'Room Name'
          DataBinding.FieldName = 'RoomName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvCustomAppsRoomNum: TcxGridDBColumn
          Caption = 'Room #'
          DataBinding.FieldName = 'RoomNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvCustomAppsComments: TcxGridDBColumn
          Caption = 'Request Comments'
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 230
        end
        object gvCustomAppsDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 230
        end
        object gvCustomAppsPrice: TcxGridDBColumn
          DataBinding.FieldName = 'Price'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsPriceNotes: TcxGridDBColumn
          Caption = 'Price Notes'
          DataBinding.FieldName = 'PriceNotes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvCustomAppspcJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'pcJobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvCustomAppsbidsubmitted: TcxGridDBColumn
          Caption = 'Bid Submitted'
          DataBinding.FieldName = 'bidsubmitted'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsbidamount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'bidamount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsLFbid: TcxGridDBColumn
          Caption = 'LF Bid'
          DataBinding.FieldName = 'LFbid'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvCustomAppsbidresultdate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'bidresultdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsApproved_Sales: TcxGridDBColumn
          Caption = 'Approved Sales'
          DataBinding.FieldName = 'Approved_Sales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsSales_Amount: TcxGridDBColumn
          Caption = 'Sales Amount'
          DataBinding.FieldName = 'Sales_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsLF_SIZE: TcxGridDBColumn
          Caption = 'LF Size'
          DataBinding.FieldName = 'LF_SIZE'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvCustomAppsLost_Sales_Date: TcxGridDBColumn
          Caption = 'Lost Sales Date'
          DataBinding.FieldName = 'Lost_Sales_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsGreen_Folder_Completed: TcxGridDBColumn
          Caption = 'Green Folder Complete'
          DataBinding.FieldName = 'Green_Folder_Completed'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsTarget_Finalized_DT: TcxGridDBColumn
          Caption = 'Target Finalized Date'
          DataBinding.FieldName = 'Target_Finalized_DT'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsFinalized_Sales: TcxGridDBColumn
          Caption = 'Finalized Sales'
          DataBinding.FieldName = 'Finalized_Sales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsFinalized_Sales_Amount: TcxGridDBColumn
          Caption = 'Finalized Sales Amount'
          DataBinding.FieldName = 'Finalized_Sales_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsLF_Size_Final: TcxGridDBColumn
          Caption = 'LF Size Final'
          DataBinding.FieldName = 'LF_Size_Final'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvCustomAppsPlanned_Shipped_Date: TcxGridDBColumn
          Caption = 'Planned Shipped Date'
          DataBinding.FieldName = 'Planned_Shipped_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsPlanned_Install_Date: TcxGridDBColumn
          Caption = 'Planned Install Date'
          DataBinding.FieldName = 'Planned_Install_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          Width = 75
        end
        object gvCustomAppsShipped: TcxGridDBColumn
          Caption = 'Shipped Date'
          DataBinding.FieldName = 'Shipped'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsCustomAppLink: TcxGridDBColumn
          Caption = 'Custom App Link'
          DataBinding.FieldName = 'CustomAppLink'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.Prefix = ''
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvCustomAppsStatusDate: TcxGridDBColumn
          Caption = 'Status Date'
          DataBinding.FieldName = 'StatusDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsStatusReason: TcxGridDBColumn
          Caption = 'Status Reason'
          DataBinding.FieldName = 'StatusReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvCustomAppsStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object gvCustomAppsReturnedToSales: TcxGridDBColumn
          Caption = 'Returned To Sales'
          DataBinding.FieldName = 'ReturnedToSales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvCustomAppsReturnedReason: TcxGridDBColumn
          Caption = 'Returned Reason'
          DataBinding.FieldName = 'ReturnedReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 230
        end
        object gvCustomAppsReceivedFromSales: TcxGridDBColumn
          Caption = 'Received From Sales'
          DataBinding.FieldName = 'ReceivedFromSales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvCustomApps: TcxGridLevel
        GridView = gvCustomApps
      end
    end
  end
  object pblJobInfo: TJvCaptionPanel [3]
    Left = 0
    Top = 39
    Width = 1555
    Height = 134
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object gbJobInfo: TGroupBox
      Left = 8
      Top = 21
      Width = 514
      Height = 102
      Caption = 'Job Information'
      TabOrder = 0
      object lbljobnum: TLabel
        Left = 29
        Top = 22
        Width = 28
        Height = 13
        Caption = 'Job #'
      end
      object lblpart: TLabel
        Left = 120
        Top = 22
        Width = 20
        Height = 13
        Caption = 'Part'
      end
      object lblJobOwner: TLabel
        Left = 295
        Top = 75
        Width = 32
        Height = 13
        Caption = 'Owner'
      end
      object lblBuyer: TLabel
        Left = 299
        Top = 49
        Width = 28
        Height = 13
        Caption = 'Buyer'
      end
      object lblSalesRep: TLabel
        Left = 192
        Top = 22
        Width = 47
        Height = 13
        Caption = 'Sales Rep'
      end
      object lblUnits: TLabel
        Left = 401
        Top = 22
        Width = 48
        Height = 13
        Caption = '# of Units'
      end
      object lblMarket: TLabel
        Left = 294
        Top = 22
        Width = 33
        Height = 13
        Alignment = taRightJustify
        Caption = 'Market'
      end
      object lblcontractor: TLabel
        Left = 5
        Top = 49
        Width = 52
        Height = 13
        Caption = 'Contractor'
      end
      object lbljobname: TLabel
        Left = 10
        Top = 76
        Width = 47
        Height = 13
        Caption = 'Job Name'
      end
      object edOwner: TcxDBTextEdit
        Left = 333
        Top = 73
        DataBinding.DataField = 'owner'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 172
      end
      object edBuyer: TcxDBTextEdit
        Left = 333
        Top = 46
        DataBinding.DataField = 'buyer'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 172
      end
      object edSalesRep: TcxDBTextEdit
        Left = 242
        Top = 19
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 40
      end
      object edUnits: TcxDBTextEdit
        Left = 455
        Top = 19
        DataBinding.DataField = 'Number_Of_Units'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 50
      end
      object cbMarkets: TcxDBComboBox
        Left = 333
        Top = 19
        DataBinding.DataField = 'bidtype'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 60
      end
      object edcontractor: TcxDBTextEdit
        Left = 63
        Top = 46
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 219
      end
      object edJobNum: TcxDBTextEdit
        Left = 64
        Top = 19
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 50
      end
      object cbPart: TcxDBTextEdit
        Left = 142
        Top = 19
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 40
      end
      object edjobname: TcxDBTextEdit
        Left = 63
        Top = 73
        DataBinding.DataField = 'job_name'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 219
      end
    end
    object gbjobsiteinfo: TGroupBox
      Left = 528
      Top = 21
      Width = 441
      Height = 102
      Caption = 'Job Site Information'
      TabOrder = 1
      object lblcity: TLabel
        Left = 156
        Top = 49
        Width = 19
        Height = 13
        Caption = 'City'
      end
      object lblstate: TLabel
        Left = 279
        Top = 49
        Width = 26
        Height = 13
        Caption = 'State'
      end
      object lblzip: TLabel
        Left = 357
        Top = 49
        Width = 14
        Height = 13
        Caption = 'Zip'
      end
      object lblsuitepobox: TLabel
        Left = 12
        Top = 49
        Width = 69
        Height = 13
        Caption = 'Suite / PO Box'
      end
      object lblstreetname: TLabel
        Left = 162
        Top = 22
        Width = 60
        Height = 13
        Caption = 'Street Name'
      end
      object lblstreetnum: TLabel
        Left = 40
        Top = 22
        Width = 41
        Height = 13
        Caption = 'Street #'
      end
      object lblSiteComments: TLabel
        Left = 10
        Top = 76
        Width = 71
        Height = 13
        Caption = 'Site Comments'
      end
      object edStreetNum: TcxDBTextEdit
        Left = 87
        Top = 19
        DataBinding.DataField = 'Street_Num'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 62
      end
      object edCity: TcxDBTextEdit
        Left = 181
        Top = 46
        DataBinding.DataField = 'job_location'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 88
      end
      object edState: TcxDBTextEdit
        Left = 311
        Top = 46
        DataBinding.DataField = 'state'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 35
      end
      object edZip: TcxDBTextEdit
        Left = 377
        Top = 46
        DataBinding.DataField = 'zip'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 50
      end
      object edSuitePOBox: TcxDBTextEdit
        Left = 87
        Top = 46
        DataBinding.DataField = 'suitepobox'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 62
      end
      object edStreetName: TcxDBTextEdit
        Left = 228
        Top = 19
        DataBinding.DataField = 'Street_Name'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 199
      end
      object memSiteComments: TcxDBMemo
        Left = 87
        Top = 73
        DataBinding.DataField = 'JobSiteComments'
        DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
        Enabled = False
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Height = 21
        Width = 344
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 874
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 906
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 842
    Top = 4
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 648
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Custom Apps')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -16
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45380.369783773150000000
      ShrinkToPageWidth = True
      OptionsTransparent.Graphics = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {
        7063745365637572655374617475734261720D0A546F6F6C426172310D0A546F
        6F6C427574746F6E310D0A50435452656672657368427574746F6E310D0A5043
        54526573657447726964310D0A546F6F6C427574746F6E320D0A504354507269
        6E74310D0A5043545072696E7450726576696577310D0A504354506167655365
        747570310D0A546F6F6C427574746F6E330D0A504354436F6C6C61707365416C
        6C310D0A504354457870616E64416C6C310D0A546F6F6C427574746F6E340D0A}
      AggregatedReportLinks = {}
    end
  end
end
