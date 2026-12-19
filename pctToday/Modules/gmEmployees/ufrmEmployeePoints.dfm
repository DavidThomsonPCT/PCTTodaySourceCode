object frmEmployeePoints: TfrmEmployeePoints
  Left = 0
  Top = 0
  Caption = 'Employee Points'
  ClientHeight = 816
  ClientWidth = 963
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 393
    Width = 963
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 425
    ExplicitWidth = 391
  end
  object pnlPoints: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 963
    Height = 393
    Align = alTop
    Buttons = []
    Caption = 'Points'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object pcPoints: TcxPageControl
      Left = 1
      Top = 65
      Width = 955
      Height = 321
      Align = alClient
      TabOrder = 0
      Properties.ActivePage = tsCurrentPoints
      Properties.CustomButtons.Buttons = <>
      ClientRectBottom = 321
      ClientRectRight = 955
      ClientRectTop = 24
      object tsCurrentPoints: TcxTabSheet
        Caption = 'Current Points'
        ImageIndex = 0
        object grdPoints: TcxGrid
          Left = 0
          Top = 0
          Width = 955
          Height = 297
          Align = alClient
          TabOrder = 0
          object tvPoints: TcxGridDBTableView
            PopupMenu = pmDeletePoints
            OnDblClick = tvPointsDblClick
            OnEditing = tvPointsEditing
            DataController.DataSource = dsEmpPoints
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvPointsReason
              end
              item
                Format = ',0'
                Kind = skSum
                Column = tvPointsPointValue
              end>
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmEmployees.styOdd
            object tvPointsID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvPointsEmployeeID: TcxGridDBColumn
              DataBinding.FieldName = 'EmployeeID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 72
            end
            object tvPointsPointID: TcxGridDBColumn
              DataBinding.FieldName = 'PointID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 64
            end
            object tvPointsIssuedBy: TcxGridDBColumn
              DataBinding.FieldName = 'IssuedBy'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 78
            end
            object tvPointsFullName: TcxGridDBColumn
              Caption = 'Employee'
              DataBinding.FieldName = 'FullName'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 120
            end
            object tvPointsIssuedDate: TcxGridDBColumn
              Caption = 'Issued Date'
              DataBinding.FieldName = 'IssuedDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              SortIndex = 0
              SortOrder = soDescending
              Width = 68
            end
            object tvPointsPointValue: TcxGridDBColumn
              Caption = 'Point Value'
              DataBinding.FieldName = 'PointValue'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 66
            end
            object tvPointsReason: TcxGridDBColumn
              DataBinding.FieldName = 'Reason'
              HeaderAlignmentHorz = taCenter
              Width = 190
            end
            object tvPointsExpireDate: TcxGridDBColumn
              Caption = 'Expire Date'
              DataBinding.FieldName = 'ExpireDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              Width = 68
            end
            object tvPointsNotes: TcxGridDBColumn
              DataBinding.FieldName = 'Notes'
              PropertiesClassName = 'TcxBlobEditProperties'
              Properties.BlobEditKind = bekMemo
              Properties.BlobPaintStyle = bpsText
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Width = 275
            end
            object tvPointsIssuedByFullName: TcxGridDBColumn
              Caption = 'Issued By'
              DataBinding.FieldName = 'IssuedByFullName'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 120
            end
            object tvPointsLoggedBy: TcxGridDBColumn
              Caption = 'Logged By'
              DataBinding.FieldName = 'LoggedBy'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 68
            end
            object tvPointsLoggedDate: TcxGridDBColumn
              Caption = 'Logged Date'
              DataBinding.FieldName = 'LoggedDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              Width = 60
            end
          end
          object lvPoints: TcxGridLevel
            GridView = tvPoints
          end
        end
      end
      object tsExpiredPoints: TcxTabSheet
        Caption = 'Expired Points'
        ImageIndex = 1
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object grdExpiredPoints: TcxGrid
          Left = 0
          Top = 0
          Width = 955
          Height = 297
          Align = alClient
          TabOrder = 0
          object tvExpiredPoints: TcxGridDBTableView
            OnDblClick = tvExpiredPointsDblClick
            OnEditing = tvPointsEditing
            DataController.DataSource = dsExpiredPoints
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvExpiredPointsReason
              end
              item
                Format = ',0'
                Kind = skSum
                Column = tvExpiredPointsPointValue
              end>
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmEmployees.styOdd
            object tvExpiredPointsID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvExpiredPointsEmployeeID: TcxGridDBColumn
              DataBinding.FieldName = 'EmployeeID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 72
            end
            object tvExpiredPointsPointID: TcxGridDBColumn
              DataBinding.FieldName = 'PointID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 64
            end
            object tvExpiredPointsIssuedBy: TcxGridDBColumn
              DataBinding.FieldName = 'IssuedBy'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 78
            end
            object tvExpiredPointsFullName: TcxGridDBColumn
              Caption = 'Employee'
              DataBinding.FieldName = 'FullName'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 120
            end
            object tvExpiredPointsIssuedDate: TcxGridDBColumn
              Caption = 'Issued Date'
              DataBinding.FieldName = 'IssuedDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              SortIndex = 0
              SortOrder = soDescending
              Width = 60
            end
            object tvExpiredPointsReason: TcxGridDBColumn
              DataBinding.FieldName = 'Reason'
              HeaderAlignmentHorz = taCenter
              Width = 190
            end
            object tvExpiredPointsExpireDate: TcxGridDBColumn
              Caption = 'Expire Date'
              DataBinding.FieldName = 'ExpireDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              Width = 60
            end
            object tvExpiredPointsNotes: TcxGridDBColumn
              DataBinding.FieldName = 'Notes'
              PropertiesClassName = 'TcxBlobEditProperties'
              Properties.BlobEditKind = bekMemo
              Properties.BlobPaintStyle = bpsText
              HeaderAlignmentHorz = taCenter
              Width = 293
            end
            object tvExpiredPointsIssuedByFullName: TcxGridDBColumn
              Caption = 'Issued By'
              DataBinding.FieldName = 'IssuedByFullName'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 120
            end
            object tvExpiredPointsPointValue: TcxGridDBColumn
              Caption = 'Point Value'
              DataBinding.FieldName = 'PointValue'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 66
            end
            object tvExpiredPointsLoggedBy: TcxGridDBColumn
              Caption = 'Logged By'
              DataBinding.FieldName = 'LoggedBy'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 68
            end
            object tvExpiredPointsLoggedDate: TcxGridDBColumn
              Caption = 'Logged Date'
              DataBinding.FieldName = 'LoggedDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              Width = 60
            end
          end
          object lvExpiredPoints: TcxGridLevel
            GridView = tvExpiredPoints
          end
        end
      end
      object tsWaived: TcxTabSheet
        Caption = 'Waived Points'
        ImageIndex = 2
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object grdWaived: TcxGrid
          Left = 0
          Top = 0
          Width = 955
          Height = 297
          Align = alClient
          TabOrder = 0
          object tvWaived: TcxGridDBTableView
            OnDblClick = tvWaivedDblClick
            OnEditing = tvPointsEditing
            DataController.DataSource = dsWaived
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmEmployees.styOdd
            object tvWaivedID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvWaivedEmployeeID: TcxGridDBColumn
              DataBinding.FieldName = 'EmployeeID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvWaivedNotes: TcxGridDBColumn
              Caption = 'Reason'
              DataBinding.FieldName = 'Notes'
              PropertiesClassName = 'TcxBlobEditProperties'
              Properties.BlobEditKind = bekMemo
              Properties.BlobPaintStyle = bpsText
              HeaderAlignmentHorz = taCenter
              Width = 521
            end
            object tvWaivedWaivedBy: TcxGridDBColumn
              Caption = 'Waived By'
              DataBinding.FieldName = 'FullName'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 145
            end
            object tvWaivedWaivedDate: TcxGridDBColumn
              Caption = 'Waived Date'
              DataBinding.FieldName = 'WaivedDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              Width = 109
            end
            object tvWaivedLoggedBy: TcxGridDBColumn
              Caption = 'Logged By'
              DataBinding.FieldName = 'LoggedBy'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvWaivedLoggedDate: TcxGridDBColumn
              Caption = 'Logged Date'
              DataBinding.FieldName = 'LoggedDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
          end
          object lvWaived: TcxGridLevel
            GridView = tvWaived
          end
        end
      end
    end
    object pnlToolBar: TPanel
      Left = 1
      Top = 24
      Width = 955
      Height = 41
      Align = alTop
      TabOrder = 1
      object Label1: TLabel
        Left = 152
        Top = 14
        Width = 46
        Height = 13
        Caption = 'Employee'
      end
      object ToolBar1: TToolBar
        Left = 1
        Top = 1
        Width = 47
        Height = 39
        Align = alLeft
        ButtonHeight = 38
        ButtonWidth = 39
        Caption = 'ToolBar1'
        DrawingStyle = dsGradient
        Images = dmEmployees.pctImages
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        object Separator1: TToolButton
          Left = 0
          Top = 0
          Width = 8
          Caption = 'Separator1'
          Style = tbsSeparator
        end
        object btnNew: TToolButton
          Left = 8
          Top = 0
          Caption = 'New'
          ImageIndex = 4
          OnClick = btnNewClick
        end
      end
      object edtFullName: TcxDBTextEdit
        Left = 204
        Top = 11
        DataBinding.DataField = 'FullName'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 201
      end
    end
  end
  object pnlNotices: TJvCaptionPanel
    Left = 0
    Top = 396
    Width = 963
    Height = 420
    Align = alClient
    Buttons = []
    Caption = 'Point Notices'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Panel1: TPanel
      Left = 1
      Top = 24
      Width = 955
      Height = 41
      Align = alTop
      TabOrder = 0
      object ToolBar2: TToolBar
        Left = 1
        Top = 1
        Width = 47
        Height = 39
        Align = alLeft
        AutoSize = True
        ButtonHeight = 38
        ButtonWidth = 39
        Caption = 'ToolBar1'
        DrawingStyle = dsGradient
        Images = dmEmployees.pctImages
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        object ToolButton1: TToolButton
          Left = 0
          Top = 0
          Width = 8
          Caption = 'Separator1'
          Style = tbsSeparator
        end
        object btnNewNotice: TToolButton
          Left = 8
          Top = 0
          Caption = 'New'
          ImageIndex = 4
          OnClick = btnNewNoticeClick
        end
      end
    end
    object pcNotices: TcxPageControl
      Left = 1
      Top = 65
      Width = 955
      Height = 348
      Align = alClient
      TabOrder = 1
      Properties.ActivePage = tsCurrentNotices
      Properties.CustomButtons.Buttons = <>
      ClientRectBottom = 348
      ClientRectRight = 955
      ClientRectTop = 24
      object tsCurrentNotices: TcxTabSheet
        Caption = 'Current Notices'
        ImageIndex = 0
        object grdNotices: TcxGrid
          Left = 0
          Top = 0
          Width = 955
          Height = 324
          Align = alClient
          TabOrder = 0
          object tvNotices: TcxGridDBTableView
            PopupMenu = pmDeleteNotice
            OnDblClick = tvNoticesDblClick
            OnEditing = tvPointsEditing
            DataController.DataSource = dsEmpNotices
            DataController.KeyFieldNames = 'ID'
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmEmployees.styOdd
            object tvNoticesID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvNoticesNoticeType: TcxGridDBColumn
              Caption = 'Notice Type'
              DataBinding.FieldName = 'NoticeType'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 165
            end
            object tvNoticesNotes: TcxGridDBColumn
              DataBinding.FieldName = 'Notes'
              PropertiesClassName = 'TcxBlobEditProperties'
              Properties.BlobEditKind = bekMemo
              Properties.BlobPaintStyle = bpsText
              HeaderAlignmentHorz = taCenter
              Width = 408
            end
            object tvNoticesEmployeeID: TcxGridDBColumn
              DataBinding.FieldName = 'EmployeeID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvNoticesFullName: TcxGridDBColumn
              DataBinding.FieldName = 'FullName'
              Visible = False
              HeaderAlignmentHorz = taCenter
              VisibleForCustomization = False
              Width = 75
            end
            object tvNoticesIssuedBy: TcxGridDBColumn
              DataBinding.FieldName = 'IssuedBy'
              Visible = False
              HeaderAlignmentHorz = taCenter
              VisibleForCustomization = False
              Width = 75
            end
            object tvNoticesIssuedByFullName: TcxGridDBColumn
              Caption = 'Issued By'
              DataBinding.FieldName = 'IssuedByFullName'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 120
            end
            object tvNoticesIssuedDate: TcxGridDBColumn
              Caption = 'Issued Date'
              DataBinding.FieldName = 'IssuedDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              Width = 72
            end
            object tvNoticesLoggedBy: TcxGridDBColumn
              Caption = 'Logged By'
              DataBinding.FieldName = 'LoggedBy'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 70
            end
            object tvNoticesLoggedDate: TcxGridDBColumn
              Caption = 'Logged Date'
              DataBinding.FieldName = 'LoggedDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              Width = 72
            end
          end
          object lvNotices: TcxGridLevel
            GridView = tvNotices
          end
        end
      end
    end
  end
  object dsEmpPoints: TDataSource
    DataSet = cdsEmpPoints
    Left = 56
    Top = 264
  end
  object dsEmployee: TDataSource
    DataSet = qryEmployee
    Left = 168
    Top = 216
  end
  object qryEmpPoints: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'EP.ID'
      #9',EP.EmployeeID'
      #9',E.FullName'
      #9',EP.PointID'
      #9',P.Reason'
      #9',EP.IssuedBy'
      #9',I.FullName AS IssuedByFullName'
      #9',EP.IssuedDate'
      #9',EP.ExpireDate'
      #9',P.PointValue'
      #9',EP.LoggedBy'
      #9',EP.LoggedDate'
      #9',CASE WHEN ExpireDate < GETDATE() THEN 1 ELSE 0 END AS Expired'
      #9',EP.Notes'
      'FROM EmployeePoints EP'
      #9'INNER JOIN Points P ON P.ID = EP.PointID'
      #9'INNER JOIN Employees E ON E.ID = EP.EmployeeID'
      #9'INNER JOIN Employees I ON I.ID = EP.IssuedBy'
      'WHERE EP.EmployeeID = :EmployeeID')
    Left = 56
    Top = 120
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 41
      end>
  end
  object qryEmployee: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, FullName'#9
      'FROM Employees'
      'WHERE ID = :EmployeeID')
    Left = 168
    Top = 168
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cdsExpiredPoints: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 264
    Top = 169
  end
  object dspEmpPoints: TDataSetProvider
    DataSet = qryEmpPoints
    Left = 56
    Top = 169
  end
  object cdsEmpPoints: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspEmpPoints'
    Left = 56
    Top = 217
  end
  object dsExpiredPoints: TDataSource
    DataSet = cdsExpiredPoints
    Left = 256
    Top = 217
  end
  object qryEmpNotices: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'EN.ID'
      #9',NT.NoticeType'
      #9',EN.EmployeeID'
      #9',E.FullName'
      #9',EN.IssuedBy'
      #9',I.FullName AS IssuedByFullName'
      #9',EN.IssuedDate'
      #9',EN.LoggedBy'
      #9',EN.LoggedDate'
      #9',EN.Notes'
      'FROM EmployeeNotices EN'
      #9'INNER JOIN NoticeTypes NT ON NT.ID = EN.NoticeTypeID'
      #9'INNER JOIN Employees E ON E.ID = EN.EmployeeID'
      #9'INNER JOIN Employees I ON I.ID = EN.IssuedBy'
      'WHERE EN.EmployeeID = :EmployeeID')
    Left = 120
    Top = 568
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 41
      end>
  end
  object dspEmpNotices: TDataSetProvider
    DataSet = qryEmpNotices
    Left = 120
    Top = 617
  end
  object cdsEmpNotices: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspEmpNotices'
    Left = 120
    Top = 665
  end
  object dsEmpNotices: TDataSource
    DataSet = cdsEmpNotices
    Left = 120
    Top = 712
  end
  object qryWaived: TFDQuery
    OnNewRecord = qryWaivedNewRecord
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvLockWait]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'#9
      #9'W.ID'
      #9',W.EmployeeID'
      #9',E.FullName'
      #9',W.Notes'
      #9',W.WaivedBy'
      #9',W.WaivedDate'
      #9',W.LoggedBy'
      #9',W.LoggedDate'
      'FROM EmployeePointsWaived W'
      #9'INNER JOIN Employees E ON E.ID = W.WaivedBy'
      'WHERE W.EmployeeID = :EmployeeID')
    Left = 609
    Top = 241
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end>
  end
  object dsWaived: TDataSource
    DataSet = qryWaived
    Left = 609
    Top = 297
  end
  object pmDeleteNotice: TPopupMenu
    Left = 337
    Top = 573
    object Delete1: TMenuItem
      Caption = 'Delete'
      OnClick = Delete1Click
    end
  end
  object cmdDeleteNotice: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      'DELETE FROM EmployeeNotices WHERE ID = :ID')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 337
    Top = 629
  end
  object pmDeletePoints: TPopupMenu
    Left = 441
    Top = 181
    object MenuItem1: TMenuItem
      Caption = 'Delete'
      OnClick = MenuItem1Click
    end
  end
  object cmdDeletePoints: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      'DELETE FROM EmployeePoints WHERE ID = :ID')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 441
    Top = 237
  end
end
