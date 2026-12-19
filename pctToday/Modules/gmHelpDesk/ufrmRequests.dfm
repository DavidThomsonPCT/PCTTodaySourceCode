object frmRequests: TfrmRequests
  Left = 0
  Top = 0
  Caption = 'Request'
  ClientHeight = 413
  ClientWidth = 1104
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 1104
    Height = 394
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = tsRequests
    Properties.CustomButtons.Buttons = <>
    OnChange = cxPageControl1Change
    ClientRectBottom = 394
    ClientRectRight = 1104
    ClientRectTop = 24
    object tsRequests: TcxTabSheet
      Caption = 'Requests'
      ImageIndex = 0
      object pnlRequested: TPanel
        Left = 0
        Top = 0
        Width = 1104
        Height = 370
        Align = alClient
        TabOrder = 0
        object grdRequests: TcxGrid
          Left = 1
          Top = 1
          Width = 1102
          Height = 368
          Align = alClient
          TabOrder = 0
          object tvRequests: TcxGridDBTableView
            PopupMenu = pmAssign
            OnDblClick = tvRequestsDblClick
            OnEditing = tvRequestsEditing
            DataController.DataSource = dsRequested
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvRequestsTicketNumber
              end>
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmHelpDesk.styOddRow
            Styles.Header = dmHelpDesk.styHeader
            object tvRequestsTicketNumber: TcxGridDBColumn
              Caption = 'Ticket#'
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 58
            end
            object tvRequestsRequestedBy: TcxGridDBColumn
              Caption = 'Requested By'
              DataBinding.FieldName = 'RequestedBy'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 90
            end
            object tvRequestsRequestedDate: TcxGridDBColumn
              Caption = 'Requested Date / Time'
              DataBinding.FieldName = 'RequestedDate'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 82
            end
            object tvRequestsRequestComment: TcxGridDBColumn
              Caption = 'Request Comment'
              DataBinding.FieldName = 'Description'
              PropertiesClassName = 'TcxMemoProperties'
              Width = 308
            end
            object tvRequestsLevel: TcxGridDBColumn
              DataBinding.FieldName = 'Rating'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 111
            end
            object tvRequestsIssueType: TcxGridDBColumn
              Caption = 'Issue Type'
              DataBinding.FieldName = 'IssueType'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 102
            end
            object tvRequestsLinkToFiles: TcxGridDBColumn
              Caption = 'Files'
              DataBinding.FieldName = 'LinkToFiles'
              PropertiesClassName = 'TcxHyperLinkEditProperties'
              Properties.ReadOnly = True
              Properties.SingleClick = True
              Properties.Prefix = ''
              HeaderAlignmentHorz = taCenter
              Width = 236
            end
            object tvRequestsPreAssigned: TcxGridDBColumn
              Caption = 'Pre Assigned'
              DataBinding.FieldName = 'UserIDs'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 76
            end
          end
          object lvRequests: TcxGridLevel
            GridView = tvRequests
          end
        end
      end
    end
    object tsAssignTo: TcxTabSheet
      Caption = 'Assign To'
      ImageIndex = 1
      object pnlAssigned: TPanel
        Left = 0
        Top = 41
        Width = 1104
        Height = 329
        Align = alClient
        ParentBackground = False
        TabOrder = 0
        object Request: TGroupBox
          Left = 79
          Top = 5
          Width = 615
          Height = 119
          Caption = 'Request'
          TabOrder = 0
          object Label1: TLabel
            Left = 24
            Top = 24
            Width = 40
            Height = 13
            Caption = 'Ticket#:'
          end
          object Label2: TLabel
            Left = 48
            Top = 51
            Width = 16
            Height = 13
            Caption = 'By:'
            FocusControl = edtRequestedBy
          end
          object Label3: TLabel
            Left = 37
            Top = 78
            Width = 27
            Height = 13
            Caption = 'Date:'
          end
          object Label4: TLabel
            Left = 237
            Top = 24
            Width = 49
            Height = 13
            Caption = 'Comment:'
          end
          object edtTicketNumber: TcxDBTextEdit
            Left = 70
            Top = 21
            DataBinding.DataField = 'ID'
            DataBinding.DataSource = dsAssigned
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Width = 145
          end
          object edtRequestedBy: TcxDBTextEdit
            Left = 70
            Top = 48
            DataBinding.DataField = 'RequestedBy'
            DataBinding.DataSource = dsAssigned
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 145
          end
          object edtRequestedDate: TcxDBTextEdit
            Left = 70
            Top = 75
            DataBinding.DataField = 'RequestedDate'
            DataBinding.DataSource = dsAssigned
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 2
            Width = 145
          end
          object mComments: TcxDBMemo
            Left = 292
            Top = 21
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsAssigned
            Enabled = False
            StyleDisabled.TextColor = clWindowText
            TabOrder = 3
            Height = 75
            Width = 306
          end
        end
        object GroupBox2: TGroupBox
          Left = 79
          Top = 143
          Width = 615
          Height = 58
          Caption = 'Assign'
          TabOrder = 1
          object Label5: TLabel
            Left = 48
            Top = 23
            Width = 16
            Height = 13
            Caption = 'To:'
            FocusControl = edtAssignedBy
          end
          object Label6: TLabel
            Left = 239
            Top = 23
            Width = 16
            Height = 13
            Caption = 'By:'
          end
          object Label7: TLabel
            Left = 418
            Top = 23
            Width = 27
            Height = 13
            Caption = 'Date:'
            FocusControl = edtAssignedDate
          end
          object edtAssignedBy: TcxDBTextEdit
            Left = 261
            Top = 20
            DataBinding.DataField = 'AssignedBy'
            DataBinding.DataSource = dsAssigned
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Width = 123
          end
          object edtAssignedDate: TcxDBDateEdit
            Left = 453
            Top = 20
            DataBinding.DataField = 'AssignedDate'
            DataBinding.DataSource = dsAssigned
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 145
          end
          object edtAssignedTo: TcxDBLookupComboBox
            Left = 70
            Top = 20
            DataBinding.DataField = 'AssignedTo'
            DataBinding.DataSource = dsAssigned
            Properties.Alignment.Horz = taCenter
            Properties.KeyFieldNames = 'FullName'
            Properties.ListColumns = <
              item
                FieldName = 'FullName'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsAssignedTo
            TabOrder = 2
            Width = 145
          end
        end
      end
      object pnlToolBarAssign: TPanel
        Left = 0
        Top = 0
        Width = 1104
        Height = 41
        Align = alTop
        ParentBackground = False
        TabOrder = 1
        object tbAssign: TToolBar
          Left = 1
          Top = 1
          Width = 128
          Height = 39
          Align = alLeft
          ButtonHeight = 39
          ButtonWidth = 39
          Caption = 'tbAssign'
          Color = clBtnFace
          Images = dmHelpDesk.imgList
          ParentColor = False
          TabOrder = 0
          object ToolButton1: TToolButton
            Left = 0
            Top = 0
            Width = 8
            Caption = 'ToolButton1'
            ImageIndex = 3
            Style = tbsSeparator
          end
          object btnSaveAssign: TToolButton
            Left = 8
            Top = 0
            Action = acSaveAssign
          end
          object btnCancelAssign: TToolButton
            Left = 47
            Top = 0
            Action = acCancelAssign
          end
          object ToolButton6: TToolButton
            Left = 86
            Top = 0
            Width = 8
            Caption = 'ToolButton6'
            ImageIndex = 4
            Style = tbsSeparator
          end
        end
      end
    end
    object tsRequest: TcxTabSheet
      Caption = 'Request'
      ImageIndex = 2
      object pnlToolBarRequest: TPanel
        Left = 0
        Top = 0
        Width = 1104
        Height = 41
        Align = alTop
        ParentBackground = False
        TabOrder = 0
        object ToolBar1: TToolBar
          Left = 1
          Top = 1
          Width = 112
          Height = 39
          Align = alLeft
          ButtonHeight = 39
          ButtonWidth = 39
          Caption = 'ToolBar1'
          Images = imgList
          TabOrder = 0
          object ToolButton2: TToolButton
            Left = 0
            Top = 0
            Width = 8
            Caption = 'ToolButton2'
            Style = tbsSeparator
          end
          object ToolButton3: TToolButton
            Left = 8
            Top = 0
            Action = acSaveRequest
          end
          object ToolButton5: TToolButton
            Left = 47
            Top = 0
            Action = acCancelRequest
          end
          object ToolButton4: TToolButton
            Left = 86
            Top = 0
            Width = 8
            Caption = 'ToolButton4'
            ImageIndex = 0
            Style = tbsSeparator
          end
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 41
        Width = 1104
        Height = 329
        Align = alClient
        ParentBackground = False
        TabOrder = 1
        object GroupBox1: TGroupBox
          Left = 9
          Top = 5
          Width = 760
          Height = 196
          Caption = 'Request'
          TabOrder = 0
          object Label8: TLabel
            Left = 24
            Top = 24
            Width = 40
            Height = 13
            Caption = 'Ticket#:'
          end
          object Label9: TLabel
            Left = 451
            Top = 51
            Width = 66
            Height = 13
            Caption = 'Current User:'
            FocusControl = edtLoggedInBy
          end
          object Label10: TLabel
            Left = 490
            Top = 24
            Width = 27
            Height = 13
            Caption = 'Date:'
          end
          object Label11: TLabel
            Left = 15
            Top = 78
            Width = 49
            Height = 13
            Caption = 'Comment:'
          end
          object Label12: TLabel
            Left = 48
            Top = 51
            Width = 16
            Height = 13
            Caption = 'By:'
            FocusControl = edtAssignedBy
          end
          object Label13: TLabel
            Left = 491
            Top = 78
            Width = 25
            Height = 13
            Caption = 'Files:'
            Transparent = False
          end
          object Label14: TLabel
            Left = 242
            Top = 24
            Width = 38
            Height = 13
            Caption = 'Priority:'
            FocusControl = edtAssignedBy
          end
          object edtRequestID: TcxDBTextEdit
            Left = 70
            Top = 21
            DataBinding.DataField = 'ID'
            DataBinding.DataSource = dsRequest
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Width = 145
          end
          object edtLoggedInBy: TcxDBTextEdit
            Left = 523
            Top = 48
            DataBinding.DataField = 'LoggedInBy'
            DataBinding.DataSource = dsRequest
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 7
            Width = 145
          end
          object edtRequestDate: TcxDBTextEdit
            Left = 523
            Top = 21
            DataBinding.DataField = 'RequestedDate'
            DataBinding.DataSource = dsRequest
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 8
            Width = 145
          end
          object mDescription: TcxDBMemo
            Left = 70
            Top = 75
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsRequest
            StyleDisabled.TextColor = clBtnShadow
            TabOrder = 3
            Height = 110
            Width = 363
          end
          object edtRequestBy: TcxDBLookupComboBox
            Left = 70
            Top = 48
            DataBinding.DataField = 'RequestedBy'
            DataBinding.DataSource = dsRequest
            Properties.Alignment.Horz = taCenter
            Properties.KeyFieldNames = 'FullName'
            Properties.ListColumns = <
              item
                FieldName = 'FullName'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsRequestBy
            TabOrder = 1
            Width = 145
          end
          object btnRFAadd: TBitBtn
            Left = 470
            Top = 97
            Width = 50
            Height = 21
            Hint = 'Add files to the above list.'
            Caption = 'Add'
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000130B0000130B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              33333333FF33333333FF333993333333300033377F3333333777333993333333
              300033F77FFF3333377739999993333333333777777F3333333F399999933333
              33003777777333333377333993333333330033377F3333333377333993333333
              3333333773333333333F333333333333330033333333F33333773333333C3333
              330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
              993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
              333333333337733333FF3333333C333330003333333733333777333333333333
              3000333333333333377733333333333333333333333333333333}
            NumGlyphs = 2
            ParentShowHint = False
            ShowHint = True
            TabOrder = 5
            OnClick = btnRFAaddClick
          end
          object btnRFAremove: TBitBtn
            Left = 470
            Top = 122
            Width = 50
            Height = 21
            Hint = 'Remove files from the above list'
            Caption = 'Del'
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000130B0000130B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              333333333333333333FF33333333333330003333333333333777333333333333
              300033FFFFFF3333377739999993333333333777777F3333333F399999933333
              3300377777733333337733333333333333003333333333333377333333333333
              3333333333333333333F333333333333330033333F33333333773333C3333333
              330033337F3333333377333CC3333333333333F77FFFFFFF3FF33CCCCCCCCCC3
              993337777777777F77F33CCCCCCCCCC399333777777777737733333CC3333333
              333333377F33333333FF3333C333333330003333733333333777333333333333
              3000333333333333377733333333333333333333333333333333}
            NumGlyphs = 2
            ParentShowHint = False
            ShowHint = True
            TabOrder = 6
            OnClick = btnRFAremoveClick
          end
          object lbFileList: TListBox
            Left = 523
            Top = 75
            Width = 222
            Height = 110
            ItemHeight = 13
            TabOrder = 4
          end
          object edtRating: TcxDBLookupComboBox
            Left = 288
            Top = 21
            DataBinding.DataField = 'Rating'
            DataBinding.DataSource = dsRequest
            Properties.Alignment.Horz = taCenter
            Properties.KeyFieldNames = 'Rating'
            Properties.ListColumns = <
              item
                FieldName = 'Rating'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsRating
            TabOrder = 2
            Width = 145
          end
        end
      end
    end
    object tsToday: TcxTabSheet
      Caption = 'Todays'
      ImageIndex = 3
      object grdToday: TcxGrid
        Left = 0
        Top = 0
        Width = 1104
        Height = 370
        Align = alClient
        TabOrder = 0
        object tvToday: TcxGridDBTableView
          PopupMenu = pmAssign
          OnEditing = tvRequestsEditing
          DataController.DataSource = dsToday
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvTodayID
            end>
          OptionsBehavior.CellHints = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.CellAutoHeight = True
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmHelpDesk.styOddRow
          Styles.Header = dmHelpDesk.styHeader
          object tvTodayID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 38
          end
          object tvTodayRequestedBy: TcxGridDBColumn
            Caption = 'Requested By'
            DataBinding.FieldName = 'RequestedBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object tvTodayRequestedDate: TcxGridDBColumn
            Caption = 'Requested Date'
            DataBinding.FieldName = 'RequestedDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 77
          end
          object tvTodayDescription: TcxGridDBColumn
            DataBinding.FieldName = 'Description'
            Width = 271
          end
          object tvTodayRating: TcxGridDBColumn
            DataBinding.FieldName = 'Rating'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 121
          end
          object tvTodayAssignedTo: TcxGridDBColumn
            Caption = 'Assigned To'
            DataBinding.FieldName = 'AssignedTo'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 66
          end
          object tvTodayAssignedBy: TcxGridDBColumn
            Caption = 'Assigned By'
            DataBinding.FieldName = 'AssignedBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 73
          end
          object tvTodayClosedBy: TcxGridDBColumn
            Caption = 'Closed By'
            DataBinding.FieldName = 'ClosedBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 61
          end
        end
        object lvToday: TcxGridLevel
          GridView = tvToday
        end
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 394
    Width = 1104
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object dsRequested: TDataSource
    DataSet = qryRequested
    Left = 32
    Top = 215
  end
  object pmAssign: TPopupMenu
    Left = 401
    Top = 232
    object Assign1: TMenuItem
      Caption = 'Assign'
      OnClick = Assign1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object CreateRequest1: TMenuItem
      Caption = 'Create Request'
      OnClick = CreateRequest1Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object Helpdesk1: TMenuItem
      Caption = 'Helpdesk'
      OnClick = Helpdesk1Click
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object Today1: TMenuItem
      Caption = 'Today'
      OnClick = Today1Click
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object Requests1: TMenuItem
      Caption = 'Requests'
      Enabled = False
      OnClick = Requests1Click
    end
    object N5: TMenuItem
      Caption = '-'
    end
    object Checklists1: TMenuItem
      Caption = 'Checklists'
      OnClick = Checklists1Click
    end
  end
  object dsAssigned: TDataSource
    DataSet = datAssigned
    Left = 112
    Top = 176
  end
  object dsAssignedTo: TDataSource
    DataSet = qryAssignedTo
    Left = 170
    Top = 175
  end
  object alAssign: TActionList
    Images = imgList
    OnUpdate = alAssignUpdate
    Left = 328
    Top = 232
    object acSaveAssign: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveAssignExecute
    end
    object acCancelAssign: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelAssignExecute
    end
  end
  object ApplicationEvents1: TApplicationEvents
    OnMinimize = ApplicationEvents1Minimize
    Left = 620
    Top = 232
  end
  object TrayIcon1: TTrayIcon
    Icon.Data = {
      0000010005001010000001002000680400005600000018180000010020008809
      0000BE0400002020000001002000A8100000460E00003030000001002000A825
      0000EE1E00000000000001002000C35B00009644000028000000100000002000
      0000010020000000000000040000000000000000000000000000000000003B3E
      3E053434342E343434643333338C333333AE333333C5333333D3333333DB3333
      33DB333333D3333333C5333333AD3333338C343434643434342E3B3E3E053535
      351A333333C4333333FD333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FD333333C43535351A3636
      3611333333C2333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333C2363636115D6A
      6A013334347D333333FF333333FF333333FF333333FF323234F8353433C63937
      32B7343433DA333333FF333333FF333333FF333333FF3334347C5B676701525C
      5C0134353520333333BE333333FE333333FD363533CE66512690DA9407A0EC9E
      02BE9D70178A313234E9333333FF333333FE333333BF34353520525B5B014044
      4403474D4D023535351D32333475403B309CC0850E7ED28F0978E89C03B1F2A2
      00D5B17C128C313234DF333333CD343434743535351D474D4D02404444044044
      440340444404444B4D020000A401E99C0358C88A0C5B323334B03D3931B44A40
      2EA4383632B133333467353636184F565601474D4D0240444404404444034044
      44034044440400225D03D4920B17F1A1016B49402E40333333EA333333FF3233
      34FF333333EA3434343728000000343E49044044440440444404404444034044
      4403404444040000FF01E79B0433DE96065F3031349A333333FF333333FF3333
      33FF333333FF3333339D63522C0DA47921073840480440444404404444034044
      440326374E03B17F190BF0A10196A676158E303134EA333333FF333333FF3333
      33FF333333FF313234EBA1731685F0A1018097722208333D4904404444034044
      440300225D03D08F0D15F1A101CAA2741698303134ED333333FF333333FF3333
      33FF333333FF303134EDAA7814A9F1A101BFBF86130E21345003404444034044
      440304255B03CE8F0D14EFA001CAC2860D76303134D7333333FF333333FF3333
      33FF333333FF303134D6C88A0C86EFA001BFBC85140D23354F03404444034044
      4403343E490480662B06ED9F026FCC8C0B6D303134CC333333FF333333FF3333
      33FF333333FF303234CDD08E0A79EC9E02644F4C3E043A414604404444034044
      44034044440400176602E49A0617E99D0371413C3098313234FD333333FF3333
      33FF313234FD483F2E9DEA9D0372DF970910122B560340444404404444034044
      4403404444043F44440400146902EB9E0342CE8D0A7D5A4A299D3B3831C23B38
      31C25D4C28A1D08E0A81EA9E0339000081024044440440444404404444044044
      44034044440340444403363F480386672D03EC9E0337EFA00173E0970584E097
      0584EFA00171EB9E0330554C42033A4146034044440340444403404444030000
      0000000000000000000000000000000000000000000000000000001000000000
      0000000000000000000000000000000000000000000000000000000000002800
      0000180000003000000001002000000000000009000000000000000000000000
      0000000000004044440344494902383939073535351C34343437343434553333
      337633333391333333A5333333B5333333BF333333C6333333C6333333BF3333
      33B5333333A5333333903333337534343455343434373535351C383939074348
      4802404444035F6D6D0134343431333333A4333333D4333333EA333333F73333
      33FE333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FE333333F7333333EA333333D3333333A43434
      34315B686801170E0E0034343472333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3434
      347213090900180F0F0034343454333333FB333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FB3434
      3454140A0A00778D8D0134353527333333E1333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333E13435
      35276E808001414646033B3D3D063333339B333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF323334E13232349E34343392323234A13333
      34E2333333FF333333FF333333FF333333FF333333FF333333FF3333339A3B3D
      3D0641464603404444035762620134343431333333DA333333FF333333FF3333
      33FF333333FF323234EC2F3135AE6A53255AED9F0288EFA0019FED9F02865A4A
      296B323334F3333333FF333333FF333333FF333333FF333333DB343434315763
      6301404444034044440340444404444A4A0334343441333333BD333333F73333
      33FF313234C070572362E2990576F1A101ACEE9F01FBEE9F01FFF0A001F6B880
      1063303134D9333333FF333333FF333333F7333333BC34343442444949034044
      4404404444034044440340444404404444044F57570136363611343434533032
      348AA7761560F2A2009CD18F0971BF840F59F2A100B1F2A100CBF4A300AF795C
      2161323234EC333333F0333333AD34343452363636114E565601404545044044
      44044044440340444403404444044044440440444404444A4903FFC00000E49A
      0624EFA0019FB88110472E3035A4313234C2433C2F784F432C6E433C2F783333
      33BA333333A33434343F3739390A8BA3A3004449490340444404404444044044
      440440444403404444034044440440444404404444043D42450400225D03EC9E
      027BEE9F025E1C263C15333333CA333333FF333333FE333333FD333333FF3333
      33C9353535180000000042474703404444044044440440444404404444044044
      44044044440340444403404444044044440440444404001E6003D5920B18ED9F
      029CFDA800163132345B333333FA333333FF333333FF333333FF333333FF3333
      33F93434345C0000000040444404404444044044440440444404404444044044
      440440444403404444034044440440444404404444040000FF01E99D0436EE9F
      018B443E3216333333B9333333FF333333FF333333FF333333FF333333FF3333
      33FF333333B93536361434409501141B89013A40490440444404404444044044
      4404404444034044440340444404404444042E3B4B0488692907EB9D036BEFA0
      017A2E31356E333333FD333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FD32333471EA9E0422E39A0532906D2607363F4804404444044044
      4404404444034044440340444404404444040000FF00E79C0445EFA001EEDE96
      0687303134BA333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF323234BCE0970598EEA001E2E39A05320000EE01404444044044
      440440444403404444034044440440444404FFFF0000EA9D035CEFA001FFD893
      078B303134C6333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF323334C8DC9506A4EFA001FAE79C04450000FF00404444044044
      440440444403404444034044440440444404FFFF0000E99D035CEE9F01FFEC9F
      027C2E303584333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF31323485ED9F0295EE9F01FBE79C04440000FF00404444044044
      440440444403404444034044440440444404FFFF0000E99D0359EE9F01FFF2A2
      00782D30356D333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF3132346EF2A20091EE9F01FAE79B04420000FF00404444044044
      44044044440340444403404444044044440400008802DF970725ED9F02B8F3A2
      007B2E303566333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF33333468F2A20091ED9F02A9D7930A1A000E6B02404444044044
      440440444403404444034044440440444404404444040000FF00E69B0533F1A1
      018F433C3048333333F2333333FF333333FF333333FF333333FF333333FF3333
      33FF333333F256472B50F1A10196E19807220000A00140444404404444044044
      4404404444034044440340444404404444044044440427374E03B682170BED9F
      0292D08E0A512E3035A5333333FF333333FF333333FF333333FF333333FF3333
      33FF2F3135A5D6920864ED9F0283755F3105373F470440444404404444044044
      44044044440340444403404444044044440440444404404444040000B001E59B
      0533EFA001A1AD7A135B3233349A303134E1313234F3313234F3303134E03434
      339CB67F1169EFA0019EE1980724000085024044440440444404404444044044
      44044044440340444403404444044044440440444404404444043E4345040009
      7902E69B0537EFA00198E69B0484A97814697B5D206A7D5E206BAD7A136FE79B
      048BEEA00192E399062B00008C02404444044044440440444404404444044044
      4404404444034044440340444403404444034044440340444403404444033E43
      45030000AC01DD960815EC9E025CF1A10192F3A200A1F3A200A0F1A1018DEB9E
      0253D7930A0F00009D013F434503404444034044440340444403404444034044
      4403404444030000000000000000800001008000010000000000000000000000
      0000000000000000000004002000000080000000800000000000000000001000
      0000100008001000080010000800000000000800000000000000000000000000
      0000000000002800000020000000400000000100200000000000001000000000
      00000000000000000000000000004044440240444403444949022D2B2B004247
      470137393908353535163434342A343434433334345C33333372333333853333
      3394333333A0333333AA333333B0333333B0333333AA333333A0333333943333
      3385333333723334345B343434433434342A35353516383939084B5353013637
      3700434848024044440340444403404444034348480335353519343434543333
      3388333333AF333333CC333333E1333333F0333333F9333333FD333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FD333333F9333333F0333333E1333333CC333333AF333434883434
      3454353535194348480340444403484E4E0236373712333333B1333333FC3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FC333333B036373712474D4D02515A5A0135363619333333D5333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333D5353636194E565601434848023839390B333333B7333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333B73839390B4348480240444403505A5A0233333386333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF33333386515A5A02404444034044440390AEAE0134343443333333F23333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33F2343434438FACAC014044440340444403434848033637370F333333B53333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FB323234B92E3035772E3135702E303574303234A0333333EE3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33B43738380E434848034044440340444403404444046B7D7D01343434463333
      33EB333333FF333333FF333333FF333333FF333333FF333333FF333333FD3233
      34E42D30358AAB791436F2A20176F2A10181F2A2017FE49A0546353433733333
      33FB333333FF333333FF333333FF333333FF333333FF333333FF333333EB3434
      34466F82820140444404404444034044440340444404414545043C3F3F053434
      3468333333E9333333FF333333FF333333FF333333FF333333E0303135787057
      243EDF97064AEFA001B5EE9F01FFEE9F01FFEE9F01FFF0A001CF7C5E203B3233
      34E0333333FF333333FF333333FF333333FF333333FF333333E9343434693C3F
      3F05414545044044440440444403404444034044440440444404424646033C3F
      3F053434343C333333A0333333E8333333FF323334C94B412E42EEA00264F0A1
      01B8F0A001B3EE9F01D9EE9F01FFEE9F01FFEE9F01FFEFA001DC926B1B3A3232
      34D9333333FF333333FF333333FF333333E93333339F3434343C3B3D3D054246
      4603404444044044440440444403404444034044440440444404404444044145
      45045A666601383A3A07343434353233347B56482B3DF1A1018DEFA001B6D994
      074F5A4A2A31E298054BF1A101B8F0A101C2F1A101C2F5A400743F3B31543333
      33F4333333FE333333DB3333338934343434383A3A0757606001414545044044
      4404404444044044440440444403404444034044440440444404404444044044
      44044044440441464604334E6C01B2804202EE9F027BEE9F01B19C7019302E30
      3591333334DF323334824B412E4656482B4153462C4236353360333333D13333
      33D833343478343535243E414103586262014146460440444404404444044044
      4404404444044044440440444403404444034044440440444404404444044044
      440440444404404444040000E501E69B0536ED9F01C5EB9E03301A263E123333
      33B4333333FF333333FD333333F2333333EE333333F0333333FD333333B63435
      3523464C4C024B52520240454504404444044044440440444404404444044044
      4404404444044044440440444403404444034044440440444404404444044044
      4404404444043B41460422345103EC9E028DEC9E0286FFFF00003434352A3333
      33D7333333FF333333FF333333FF333333FF333333FF333333FF333333D73434
      3429535D5D024044440440444404404444044044440440444404404444044044
      4404404444044044440440444403404444034044440440444404404444044044
      440440444404001A6203D6920B18ED9F02BCE79C043BFFD20000333333843333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      3384525C5C014044440440444404404444044044440440444404404444044044
      4404404444044044440440444403404444034044440440444404404444044044
      4404404444040000FF01E59A0539ED9F02BBE59B07142E313621333333D13333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33D1343535214D5555023F4344043F4345044044440440444404404444044044
      4404404444044044440440444403404444034044440440444404404444044044
      44043F434404FFFC0000EB9E0353EE9F02AA765C270D33333498333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF33333399383A3B091C2E6202132468023237550240444404404444044044
      4404404444044044440440444403404444034044440440444404404444043F44
      440400176503E49A0534ED9F02B7F0A1019D3535343B333333EC333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333EC3B38323DF0A10165EC9E028BDF98072700087002404444044044
      440440444404404444044044440340444403404444044044440440444404313C
      4A049A732108ED9F02ABEE9F01FFF1A1019C34343374333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF403B307CF1A101B9EE9F01FFEC9E028B00007E023E4345044044
      4404404444044044440440444403404444034044440440444404404444042938
      4D03B380180BED9F02BBEE9F01FFF0A1019C34343384333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF3F3A308CF1A101BAEE9F01FFED9E029B1D3151033D4345044044
      4404404444044044440440444403404444034044440440444404404444042938
      4D03B380180BED9F02BAEE9F01FFF0A1019D3434344D333333F0333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333EF473F2F54F0A101BAEE9F01FFED9E029A1A3053033D4345044044
      4404404444044044440440444403404444034044440440444404404444042938
      4D03B380180BED9F02BAEE9F01FFEE9F019E37373518333333D4333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333D26853271FEFA001BCEE9F01FFED9E029A1B3052033D4345044044
      4404404444044044440440444403404444034044440440444404404444042C39
      4C03AE7E1A0AED9F02B8EE9F01FFEE9F019E37373517333333D1333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333D06953271EEFA001BCEE9F01FFED9E029804245B033E4345044044
      4404404444044044440440444403404444034044440440444404404444043C42
      4604313C4A04EB9E036CEE9F01EAEE9F01A03B393514333333CD333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333CC7359251DEFA001BDEE9F01DFE99C03520000A802404444044044
      4404404444044044440440444403404444034044440440444404404444044044
      4404333D4A0464553E04E99D035AEE9F01B1916A1E12333334B3333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF323234B2BE841021EE9F01BFE69B043F2F38530339404704404444044044
      4404404444044044440440444403404444034044440440444404404444044044
      44044144440400008A02DF96081FED9F02C0F2A201332F31356D333333FE3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FE2D30356CF1A1014FED9F02B3C989120F0C28580340444404404444044044
      4404404444044044440440444403404444034044440440444404404444044044
      4404404444043A4146042C394F03EC9E0283EEA0019C5D4B2A23323334BF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3132
      34BE8161202DEFA001B3EB9D03640000FF013F44440440444404404444044044
      4404404444044044440440444403404444034044440440444404404444044044
      4404404444044044440400077202DD96081CED9F02B6EFA0017F50442D363031
      34AF333333F6333333FF333333FF333333FF333333FF333333F62F3134AF6852
      263EEFA00198ED9F02A0CB8C100F102B57034044440440444404404444044044
      4404404444044044440440444403404444034044440440444404404444044044
      44044044440440444404404444040000A001E49A062AED9F02B4EFA001A0C588
      0D45413B30502E30357E2E3035962E3035962F31357E49402E54CC8C0B52EFA0
      01AFED9F02A1DE96081B00027802404444044044440440444404404444044044
      4404404444044044440440444403404444034044440440444404404444044044
      44044044440440444404404444043F44440400009001DB950919EB9E027EEE9F
      01BFF1A101A7F0A1017DEC9E0268EC9E026AF0A10182F1A101ADEE9F01BCEA9D
      036CD2900E100011710240444404404444044044440440444404404444044044
      4404404444044044440440444403404444024044440340444403404444034044
      4403404444034044440340444403404444033F44440313275E02966E2603E49A
      0524EC9E0265EE9F0197EE9F01ADEE9F01ABEE9F0191EC9E025BE098071C765C
      3C01333B4B024044440340444403404444034044440340444403404444034044
      4403404444034044440340444402100000080000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000020000000200000000000000200000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000280000003000000060000000010020000000
      0000002400000000000000000000000000000000000040444401404444034044
      4402404444034044440240444403454A4A01484F4F02BFE9E9009FC0C0007F97
      97004F57570138393908343535113435351F3334342B3434343B333333483434
      3455333333613333336B333333753333337C33333381333333803333337D3333
      33743333336C3333336134343456333333473434343B3434342B3435351E3435
      351138393908535D5D0180999900A0C0C000CAF0F000484E4E02454A4A024044
      4403404444024044440340444402404444034044440140444402404444034044
      4404434848034E565601434848023839390B3535351E34343435343434523333
      336F33333391333333AD333333C5333333D6333333E3333333EC333333F23333
      33F7333333FA333333FC333333FD333333FE333333FF333333FF333333FE3333
      33FD333333FC333333FA333333F7333333F2333333EC333333E2333333D63333
      33C4333333AE3333338F3334347034343450343434363535351C3839390C444A
      4A01566161014348480340444405404444034044440340444402404444044449
      49033739390C3434344434343483333333B6333333D8333333EE333333FA3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FA333333EE333333D8333333B53334
      3484343434433739390D454A4A0240444405404444024044440342474703393A
      3A0B3333338B333333F3333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333F33333338A383A3A0B424747034044440340444402464C4C033535
      351A333333D7333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333D63535351A464C4C034044440240444403464C4C023637
      3714333333CA333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333C936373714464B4B02404444034044440241454504393B
      3B06333333A9333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333AA393C3C06414545044044440240444403404444035864
      64023333337D333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF3333337C5A676701404444034044440340444401404444040000
      000034343448333333F5333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333F4343434470000000040444404404444024044440340444403464B
      4B0335353517333333CC333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333CD35363618464C4C03404444044044440240444402404444044044
      4404474D4D0333333380333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FC333333F1333333F1333333F23333
      33F4333333FD333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF3334347F474D4D0240444404404444044044440340444403404444044044
      44045A6666013435352B333333DE333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FC333333BC2F31355E262C3838262C3837272C3839272D
      373D30313566333333BE333333FC333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33DC3434342A515A5A0240444404404444044044440240444402404444044044
      4404404545044146460333333376333333FC333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FA333334A33A383517F3A30225F2A2014BEFA0024EF2A2014DEFA1
      024BFAA7012136353619333333B0333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FC3333
      3377444949034045450340444404404444044044440340444403404444044044
      440440444404464C4C0335363613333333AC333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FE333333E33333
      34A12E30365400164610EA9D0337EE9F01D7EE9F01FAEFA001FAEE9F01FAEFA0
      01FAED9F02D3F6A400302D303647333333F4333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333AD3636
      3615484E4E024044440440444404404444044044440240444402404444044044
      440440444404404444044D56560234353520333333A9333333FA333333FF3333
      33FF333333FF333333FF333333FF333333FF333333F333333398272D382C9B71
      1D0DF2A2022EEC9E0263EE9F01BEEE9F01FFEFA001FFEE9F01FFEFA001FFEE9F
      01FFEFA001FFED9F02791B263B1A333333DA333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FA333333AA353535215762
      6201404444054044440340444404404444034044440340444402404444044044
      44044044440440444404404444044C5454023637371134343463333333C73333
      33F8333333FF333333FF333333FF333333E43132345F67532F0BEFA10243ED9F
      02AEEE9F01EAEE9F01EDEE9F01F0EFA001FFEE9F01FFEFA001FFEE9F01FFEFA0
      01FFEE9F01FFEEA001821B273D15333333D2333333FF333333FF333333FF3333
      33FF333333FF333333FF333333F8333333C53334346336373712545D5D014044
      4405404444034044440540444403404444044044440240444402404444034044
      440440444404404444044044440440444404444949034E565601353636173334
      345B333333B4333333F3333333E53032354DE1980A10ED9F0285EE9F01EEEE9F
      01D1ED9F0277EEA00332EB9E026BEE9F01F7EFA001FFEE9F01FFEFA001FFEE9F
      01FFEFA001F9EE9F025B242B3829333333E6333333FF333333FF333333FF3333
      33FF333333F1333333B53434345B353535165F6D6D01464B4B02404444054044
      4403404444054044440340444405404444034044440340444402404444044044
      4403404444044044440440444404404444044044440440444404434848026372
      72013637370D3434344831323446CE8E0D12EE9F019CEE9F01F2ED9F028BE79C
      061B1E283C19262C3831BB83120FEE9F0176ED9F02B2EE9F01B4ED9F02B4EE9F
      01B2ED9F0275D9950A0F3233347B333333FE333333FF333333FF333333E73333
      339E343434453738380E606D6D01434848034044440440444404404444034044
      4405404444034044440540444403404444054044440240444403404444034044
      4405404444034044440440444404404444044044440440444404404444044044
      44044347470400288801C3871B05ED9F0286EE9F01F2ED9F02726E552C0D2F31
      3554333333CB333333E4323334672E3237188263240D8E6B210C926D200C7B5F
      260E2A2F381532333466333333E9333333FF333333E23333338E34343433393B
      3B08515A5A014348480340444404404444044044440440444404404444044044
      4403404444054044440340444405404444034044440340444402404444054044
      4403404444054044440340444404404444044044440440444404404444044044
      4404404444040000F501EA9D034AEE9F01EDED9F028DD8901F06313235343333
      33D7333333FF333333FF333333F8333333D0333333AF333333A8333334AB3333
      33AF333333CE333333F7333333EA3333339134343430393B3B04515B5B024146
      4603404444044044440440444404404444044044440440444404404444044044
      4404404444034044440540444403404444054044440240444403404444034044
      4405404444034044440540444403404444044044440440444404404444044044
      44040F2B5703CD8E0E10ED9F02B9EE9F01CDDB940A1E0000D8013B3D3D083333
      3372333333FB333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FB3333337040444404545F5F0141454504404444034044
      4405404444034044440440444404404444044044440440444404404444044044
      4404404444044044440340444405404444034044440340444402404444054044
      4403404444054044440340444405404444034044440440444404404444044044
      44040000FF00E89C044BEE9F01F1EA9D0368FFFF0000464D4D033434341B3333
      33C2333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333C13434341A464C4C0340444403404444054044
      4403404444054044440340444404404444044044440440444404404444044044
      4404404444044044440440444403404444044044440240444403404444034044
      4405404444034044440540444403404444054044440340444404404444043940
      470459513B04ED9F029AEE9F01DAE097071F0002750250595901343434763333
      33FE333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FE33343477545E5E0140444404404444034044
      4405404444034044440540444403404444044044440440444404404444044044
      4404404444044044440440444404404444034044440340444401404444044044
      440340444405404444034044440540444403404444054044440340444404000C
      6D02D6920B19EE9F01D4ED9F029D6D5B35053846540235363617333333CB3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333CA35363617484F4F02404444054044
      4403404444054044440340444405404444034044440440444404404444044044
      4404404444044044440440444404404444044044440240444403404444034044
      4404404444034044440540444403404444054044440340444405404444030000
      F001E69B0439EE9F01EEEB9D0365FFFF0000FFFFFF003434344D333333F43333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333F43434344B79909001404444034044
      4405404444034044440540444403404444054044440340444404404444044044
      4404404444044044440440444404404444044044440240444402404444044044
      440440444404404444034044440540444403404444054044440340444405FFFF
      0000E99C035CEE9F01EFE59B053EFFEF000034353524333333C8333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333C8343535234A5151024044
      4403404444054044440340444405404444034044440540444403404444044044
      4404404444044044440440444404404444044044440340444403404444044044
      4404404444044044440440444403404444054044440341444405313A4C03FFFF
      0000EE9F0174EE9F01E6E3990628000D550533333394333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333963A3C3B07383D
      4D031C1F72010000F701282E66013E4345054044440340444405404444034044
      4404404444044044440440444404404444044044440240444402404444044044
      440440444404404444044044440440444403404444052E3A4B0391692A07E79C
      043BED9E02B6EE9F01DDE99E051C2E303635333333E9333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333E932333537EAA0
      080CE89C035CEB9E0269E199062F5A513D033D42450440444403404444054044
      4403404444044044440440444404404444044044440340444403404444044044
      4404404444044044440440444404404444044044440300009902EA9D0356EE9F
      01EBEFA001FFED9F02D9EDA0041A3132347D333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF2F31357AED9F
      0336EE9F01EEEE9F01FFEE9F01D6E29906340000FF0140444405404444034044
      4405404444034044440440444404404444044044440240444402404444044044
      4404404444044044440440444404404444043C424604504C3E04EC9E029DEFA0
      01FFEE9F01FFEFA001DAC1870F23313234AD333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF2F3134ACDB95
      0744EE9F01F3EFA001FFEE9F01FFEB9E026A0000FF0140444403404444054044
      4403404444054044440340444404404444034044440340444402404444044044
      4404404444044044440440444404404444043940470366583506ED9F02A3EE9F
      01FFEFA001FFEE9F01D9B6801225323234BB333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF303134B9D08E
      0A47EFA001F3EE9F01FFEFA001FFEA9D0371FFFF000040444405404444034044
      4405404444034044440540444403404444044044440240444402404444034044
      4404404444044044440440444404404444043A4146046C5B3305EC9E02A2EFA0
      01FFEE9F01FFEFA001DAC2870F22313234AA333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF2F3134A8DC95
      0744EE9F01F3EE9F01FFEE9F01FFEB9E026F0000FF0040444403404444054044
      4403404444054044440340444405404444034044440340444402404444044044
      4403404444044044440440444404404444043A41460466573505ED9F02A3EE9F
      01FFEFA001FFED9F02DAE89D051B2F313548333333E7333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333E62A2E3744EC9E
      033DEE9F01F3EE9F01FFEE9F01FFEB9D0371FFFF000040444404404444034044
      4405404444034044440540444403404444054044440240444403404444034044
      4405404444034044440440444404404444043A4146046A5A3405ED9E02A2EFA0
      01FFEE9F01FFEE9F01DADD97091D222A3A11333333CC333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333CB071B420FE89C
      043FEE9F01F3EE9F01FFEE9F01FFEB9E026F0000FF0040444404404444044044
      4403404444054044440340444405404444034044440340444402404444054044
      4403404444054044440340444404404444043A41460468583505ED9F02A3EE9F
      01FFEFA001FFED9F01DAE29A071C252D3C12333333CB333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333C90D204310EA9D
      033DEE9F01F3EFA001FFEE9F01FFEB9E0271FFFF000040444404404444044044
      4404404444034044440540444403404444054044440240444403404444034044
      4405404444034044440540444403404444043A41460358513B05ED9F029EEE9F
      01FFEE9F01FFEE9F01DADD97091D212B3C10333333C8333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333C7031A450DE79C
      043FEFA001F3EE9F01FFEFA001FFEA9D036CFFFF000040444404404444044044
      4404404444044044440340444405404444034044440340444402404444054044
      4403404444054044440340444405404444033F4444040000DA01EA9D0363EE9F
      01F3EE9F01FFEE9F01DAE098071C222C3D0F333333C6333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333C4041B470DEA9D
      033EEE9F01F3EFA001FFEE9F01E1E69B043A0000D30140444404404444044044
      4404404444044044440440444403404444044044440240444403404444034044
      440540444403404444054044440340444405404444032A384D04B983150AE89C
      044EED9F02B7EE9F01E2E0980725071D4708333333B6333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333B600005F06E89C
      044DEFA001F3EC9E029BE79B043964523A053940470340444404404444044044
      4404404444044044440440444404404444034044440340444401404444044044
      44034044440540444403404444054044440340444405404444033B424604FFC7
      0000EB9D0355EE9F01F0E99C0344FFFF000033333390333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF3333338DFFFF0000ED9F
      0275ED9F02E7EB9D0329FFFF0000393F48034044440440444404404444044044
      4404404444044044440440444404404444044044440240444403404444034044
      4404404444034044440540444403404444054044440340444405404444030000
      8802E1980627EE9F01E2EC9E028AC27300003434344C333333F5333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333F53233344CFFAE0309ED9F
      02BAEE9F01BEBC85150F102B5603404444054044440340444404404444044044
      4404404444044044440440444404404444044044440240444402404444044044
      4404404444044044440340444405404444034044440540444403404444052E3B
      4B03906E2607ED9F029EEE9F01DCE79B06271825400F333333B6333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333B70E1F420DEB9E034CEEA0
      01EFEA9D036D0000FF003F444405404444034044440540444403404444044044
      4404404444044044440440444404404444044044440340444403404444044044
      4404404444044044440440444403404444054044440340444405404444034044
      44050000FF00E59B053CEE9F01E7EC9E0299FAA60B083132353E333333E03333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333E02F31353CEB9E051BEE9F01C4ED9F
      02CADE97081B0014670340444403404444054044440340444405404444034044
      4404404444044044440440444404404444044044440240444402404444044044
      4404404444044044440440444404404444034044440540444403404444054044
      4403363F48047A603504EB9E027BEE9F01F2EB9E0278C18615083032354C3333
      33D6333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333D62E30354ADA950915ED9F02A3EE9F01EBEA9D
      034E00009E023F43440340444405404444034044440540444403404444054044
      4403404444044044440440444404404444044044440340444403404444044044
      4404404444044044440440444404404444044044440340444405404444034044
      440540444403152D5503CE8E0E0EEC9E0297EE9F01F3EC9E0288E29A0815232A
      39273233348B333333D7333333F5333333FE333333FF333333FF333333FE3333
      33F5333333D73132348B252C3928E99E0426ED9F02ADEE9F01F0EB9E026C8566
      2D052F3B4B034044440440444403404444054044440340444405404444034044
      4405404444034044440440444404404444044044440240444402404444044044
      4404404444044044440440444404404444044044440440444403404444054044
      4403404444054044440308265D03D5910C10EB9E028AEE9F01F2ED9F02C2EEA0
      0252CA8C0E13232B3A1C282D37412E3035612F313571303135712D303560282D
      37422E31361DD4910B1DEFA00169ED9F02D9EE9F01E5EA9D0364A87921062333
      5203404444044044440440444404404444034044440540444403404444054044
      4403404444054044440340444404404444034044440340444402404444044044
      4404404444044044440440444404404444044044440440444404404444034044
      44054044440340444405404444031F315503BD851508E89C0356EE9F01C9EE9F
      01F2EE9F01C8EE9F0280F1A1014DF4A3012FF0A20325F5A40225F1A20235F2A2
      0155EE9F0291EEA001D6EE9F01F2EE9F01B1E49A053B6F593C032E394E044144
      4404404444044044440440444404404444044044440340444405404444034044
      4405404444034044440540444403404444044044440240444402404444034044
      4404404444044044440440444404404444044044440440444403404444044044
      4403404444054044440340444405404444033940490400157301D4920B19EA9D
      035FED9F02B2EE9F01E2EE9F01EFEE9F01EAEE9F01E5EE9F01E6EFA001ECEE9F
      01EEEEA001DAEC9E02A1EA9D034CC287130F000977013B414604404444044044
      4404404444044044440440444404404444034044440440444403404444054044
      4403404444054044440340444404404444034044440340444402404444024044
      4402404444024044440340444402404444034044440240444403404444014044
      44034044440240444403404444024044440340444402404444020000AB010000
      FF00C68A100AEA9D0329EB9E0251EFA00171ED9F0181EFA0017EED9E026BED9F
      0248E2990621E1980704CF920900383E49023F44440240444402404444024044
      4403404444024044440340444402404444034044440140444403404444024044
      4403404444024044440340444402404444024044440100E00000070000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000020000000000400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000011
      0000000000000000000000000000000000000000000000030000000000000022
      0000000000000020000000000000000000000000000000000000000000000000
      0000000000000000000001000000000000000100000000000000010000000000
      0000010000000000000001000000000000000100000000000000000000000000
      0000000000000022000044000000000200000000000000000000080000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000020040000000089504E470D0A1A0A0000
      000D49484452000001000000010008060000005C72A86600005B8A4944415478
      DAED9D777855C799FFBFEF9C736E5705217A3360306E20C0051B8311B8C6256E
      71E29662274E6227BBC926DE6CE2B44D7EC97AD3BCC96EBA633B8E7BDC1BC5C6
      C6D8A6080336068CC1748184BA6E3965E6FDFD71EF156A5748A072EED539CFA3
      0774EF47337366DE77CE9C99EFBC43C8709597CF4FFF9752FF32002C5BB6C2E3
      3CCEE37284D3D1C995FA63022052FFAA74021E971D1CB1227FAC4695ECDBCCF1
      48A40D97B48415F81F80EA002A05F81500FFC4116B71CB7D785CDF7140271D40
      AB3FD65309C8A364E2712EE0DE033065D90A3C94F2E16B0119F96B0300F683C8
      07621D601D4C9A266D118C1D3234C7D46C3D24CD5089AD745D11C801D801C381
      2EAC65C3F3EC8A4584D5C92CD49701C5C8D849B8B25E3CAE4BEE485BB61B32F8
      0068A93FB6D06AF8E07103CB0969594C1A2F7D7525F0600320085008E889E63C
      5FBC6E380B7D9CED8F8C9246B084491B0AA0044011803C80F3C0080A651BC44A
      67D28412BA04C801C1021003D004A009CC359A93A8118E55034DEC778CD0C74C
      622F18F560D18CCAE5F665AFFD1E677CB094568F39D1888786EA2C34D7D79FC7
      B5700040ED470004208064EF61B7FFE3569700E0F7B8FEE0D8AF5B512DBFA6D2
      7A60F37E2B707F9306E5E4E12631128A4F81E29388790A0B6D8A152A1EA9841E
      52C20882C840FB8B01A16C909260A141091D2042478E21940D0090BE2094304C
      10C5003483B007C4DB30F2FC0F9FFBF4BCCDAFD77CB463D89E77EAA66F7EA1EE
      E9A5AF98078830B2638A5950CF838A4BBF1E803AE9397C48F61C0924DF1D5AFE
      38C50A243B09239589C7F53277CB8408FC3149F543FC7E00FAFA853FF0EF3CFD
      D3C552F7CF00702698CB4034194011310784B440CA010B1D4AF3813B716A6246
      2F732CA41515D2AE6121B64A3DB09A49BC0D569BC0540DC05EF4F7CB40AC8412
      BA2BEB793071EDFC3CFDE0977ABB0F351CE93954EB5EA3AB4C3CAEF7B833AEFD
      1CEA76AFA42DB36F2FAA1935737253D1F8B3EC40C15C26310B40298060FAA9DD
      074EDD138E483911A51911A5F9C631D16200CD80D803C1ABC0F4EA6B9F7A74F5
      CCE5DFAF99B0E9118E47865BD2082648497EFEEDF707BC9E071B976E3A244708
      00E00050E911808623BD42876183DB6F2E27B8FBEB01CDAFE989FA519A155BC8
      42BF54EA813394EE2F65EAF0AA36D0CEDF1D2E219CC46EDD8EAF24E5BC24B5C0
      4A7BF8E8C3686860DC5CE8FEF6C84DCE9FFAD74EFD309597CF27243B00A0D58C
      A1E7FCFDC4DDDF80D477A79252570A697E82584D66A1FB5CE8D4C7CA3531D146
      30FF13442F406167F1C18DCEACA5DFE9F4F5202BDA2D3B391DC907BC0980972D
      5BD1F2D44FAF13B20B0B9D735CC3D013D5DA453F026E0844C07C0E886E20E672
      A1EC61C48AB2C4A97BC2E5013807446702F832049EA92F9DF648D5E8333E3C61
      D33F5473C158DBF18513C4522D5BF6BA6BDB2D473813AD96055B4F0202F09EFC
      7DC909E524565DF5BF2A1A1A1786C0F9003E07603E3117F681132A528EC5424B
      28CD6F32910D7014A028924F018798597312062947574237941E08335110C989
      607FEAC747CCD4EB13888E59A9D9B1970DABF97EC36A5CCDA49B0DDF3CC395ED
      966B1C70C4CF3B59037267A1B399134ADA77BDBA327EFEFD0D7E30CF05E18B00
      5D0020BF179EC00C200EA0118C7D04F5B16E452B753BB69F49DB67050B0E28CD
      570D964D605820E10050BE783D0DDDB72EE04FD41989D050E7F0E859961DC8D7
      000E805100A0048C61C46A946EC72612CBB152F38D557AA034F544F777B37C47
      BB8FFD4CF438187F05C9CD6052E57FBFD215ED96EB1CD04907E0F642671B1788
      1EB62A16FFD8AC9C78FE74806F07E81A004381E3729A28131D00F01E181B00BC
      0FC23623DE503D7EF3936AD28687EC133E589738BD06D62100FFD12AAD5BA60D
      4771538C3E1A352AE0187E43732C7BC2FEFD89864888EFDF52D9C2FD0EC06900
      1E1BE6F36D2A5B14DA73D2278CBD533FA1DBBEC82830A682700A801900A61173
      899096FF383BB11D60FE33483C78CEF3B75786AB3E0A4823E8737BFB6639D7A9
      12D0ED85CE0A4E48DB18B67F9BF9D83736452C7FE846107D19C009E93AEFA1F3
      3329BB01109BA51E58995C6FE70D203A0C256333DFFC2516BEFA73DA563A3160
      050A0CA9F91C167A02CC6AD9F2E37FA716D2B20BAB76C5CD503E3FB3762BF0D7
      3A8021A08988E698A3753B3A17C0998E119CA3F4C004260A67B88FA3DDAF4DCC
      6BFCB1C3BF9DBAFAF7AF4E5DFD7F8D0DC3A6599A9350CFBFE52D1DF606D75E09
      D8BE03482B01BD9EF738387FAC466F183A55BD75C5FFCD529AF16F0016A2D590
      B907CE1FD59CC456DD8A2E17D25CEE18E10A2B6F4C1DECA8C22D79037ABF5F9C
      104461DCA15D43227ECD8E6BDB67DE22DE5DF8BD7CC7179E0DA01CA085002622
      3987D0B3918EB41B09785409ED97B2BC742B5EAF076E2E724DFBE600D77D25A0
      8B0AED728E04B10C44EA7669AB2FFE555EE5090B6E64A1DD0160145A5DDD7006
      067080945CEE8FD5BC54B26FCDBA69EF3E76E095979F89FD06C0D75B816EAA17
      CD31132C34B5E4C6E7014087A03100CE2756570A69CF25E514F6F0F58099B001
      C04FC0781E8059FEF72B5C73BFD9C665520252AB1E414FFDB182A704EC11C724
      84613507FCD11AEDD5CF3C39ADB968DCB798C4A5E8D9449904B01DC093C2B19E
      9AB6FA773B4E79F3174E3C5C2A014A80C0CFACD9EE8AFBED0E77D2ED3F41D1A1
      8DB477CA65C3EA4A4F3A331E29BD5C1AE10B986804DACD3D1DA55EEAC0F82388
      7EC937E7572D5E382FC4245C77BF59C2B557023A9E12F0789D5F6822D854E9AF
      2B3D3950B1F8A78BCDD0D0FF60A253D0EEEAC2C81580AD003F04D0E345873EDA
      B9F86F971AF5C3C6F9A41E708EA77C175EB8104210398E4CBECB0B611716E625
      E271939F79E6A516EE8A2B2E4230E8A7BABA26BF526C10C1F1FB8D84E3287EF1
      C5A5C7517F1C30CC667DD8BEEDE613DFDC8868A4E834306E02D1954072CF5037
      5F0F1C62F572A47EF74F163C7CDD663358241D23942056AEB1832CE13C25606F
      718B169E0B250C5158BDD5B775CE170BB7CFBCE5B376A0E05F98A804EDAE0C46
      CE007603FC77000F40F37D74F7D742587DEA3941A9E9C75DBE73CF9D0B66D688
      289F9943524AB22C473233119196FA5B038020225BD3842022C1CC96E3C846A5
      944944B610C26266555A5A042104D9B6E3578A7DCCDCF3CEE986A700860F4433
      40F44562BE4248ABA8BB7303425A1FE876FCEE92BDEF3CD3543CD1A9FBD6DC01
      B7832CE33A2801D31D00C15302769B5BBC602E94D045F1A1F77DAB2FFAC58803
      93177DC3F1853FCB4421B4BB32387F23802701FE2D1436161FDC28672EFF7E8F
      CA4744BAA609ABB03092D8B26537699A08032822A2D100C602184344E390DC40
      54C8CCF900F2010471245844722228D91931334B24350575AD7EAA99791F80BD
      9A260EE9BA562584A826A21A6696AB56BDDDE3FA0BFD66338839A40CDF62A907
      EF90BA7FAED27CFE6ECE0D1C60D00F41EA7E804CDC5CE87A7B71191747AB87BC
      A704EC2177C1FCB3C04213450737F9DEB8FAFE09D563CEF8A13442577673C38E
      62A23500EE01AB97018A757762EBF2CB2F826168148F9B3EDB767CCDCDF19065
      39C39452A703389988A60338114031801011F9917AD7666664BAA895D375C131
      1199A972D531F35600EF33F3FB00D603D82DA56C3EE9A4C9A8A9A90D28A532AE
      222D5A782E9874E14BD4FB834D95DAAA2BFF587468DC3957B1D0BE8AE4326957
      F5971E2134007C0F805FFB63B5D1739FFC9C6BEDC58D1CE029018FDDF98944D1
      A1F77DAF5DFFF8D4DAE1A7FE441AC18B983A3EBA3A31DE7A26FA0BC0FF03BFB3
      1BA68EF207AFE856BEE79D770E82C100353434974AA96628A5E632F32C002723
      292A6A3BD9D83DA7EE0DCE027018C026667E5BD3C4DB3E9FB1353F3F5C3D6DDA
      F8C4BE7D5578ECB16733D733B33D74FFDAF8233F8C0289C69900EE0270298040
      37E6066200FE4793F19F5DFA7FE798D182D1DED2750F39C05302F668D80F2251
      7470A3EFD54F3F39ADAEF4947BA4115CD8CD61EB2606FE1302CF82D1ED61EB8C
      193300C01082A610D125005D04E034662E4486CEBB1F9DBF3DC7001A98790333
      BF00E045245735ECF5EBD7777DBF37BE06A001802800D4ADC4FCAF42DA23BA31
      3760EA76F44FE3DF7BFCE7A7ACFCEFC3F525532DA11C57D84B96709E12B03BDC
      A285F3C04462C8810DBED7AE7FECC4DAE1A7FEB73482E5DD707E4709DF734C74
      37C2CDEF231646779C7FC68C1920A20033CF24A24F11D1A544341680D6CF4E7D
      AC9C04B007C073CCFC2833AF9F37EFF4C4071FEC0A3173C67A2EFCF95BF0C76A
      8CC69229173ABED0F795E62FEB866EC022E63F08C7BA9B85A8B7BE346EC0EDC5
      CD9CA7043C068E4913432A37F8DEBCF28FE3ABC69EFDDFD2085ED20DE76F529A
      F17B86F82F401D865E08DC405DE65B57D7042232987906805B015C46C95585DE
      7A97EF6F8E0154037846D3C483E17060B3DFEF8B49A92C22524B96BCDAAE9E85
      D0ED5820DCB0572CFFCCD3931A874CFA2E0B7139DA45AFEE64846532D17F03F8
      0980386E2EC80ABB1A40CE5302769763A18982EA6DBEF58B7E387CDFE48BFE9F
      3442D71DFD9D5FAB56A4FF9835FF9FC12A8E5BF2BBCC371E3715918668343A9E
      88BE4444370018E552A73E56EE00808799F97F0F1FAEDB39644821D6AF5FDF69
      BD10B3BD64F9EB31FA5BC35010BE87646718EC58CF6D5E0F9A01FE0194BA37DC
      74C03EEBD9AFBADAAEFA9BCBA404D4264E1CDFFA431D49E737DD50E881E69884
      0846ABFC3B4FFD54C1C7A77EEA5BD217BE99936BE86DAE76CEBF9785F1AF6C84
      1E003B166E29E832DF86866665594ED0719C4F12D1AF89E86A000559E2D43DE1
      F298F94C669E1B0A05EA017C3C62C40867FAF4133BD60B51E2C189E379E769D7
      C700AC4252B55646CCFE2E26067D006681C49E592FFFD7E6407C7F8085E64ABB
      1A08AE959FA7C5400A8014A9EFD36BC22DCEDFBA11DD7E737DA5EDD7ED58A0A9
      68A27FDBEC2FDCE8F8229F3FEA521F899D4CFA5755A4E05128D3C1CD5D3B7F53
      535C49A94612D14F00FC09C02C2485392DE9BBDCA97BCA09229A4D447F22A21F
      03183161C2A8F46B67C7F6B8B900003781E81E52CE0F856336743D3148C5C4FC
      E38D0BBFBA28D4B85F03B30BED6AC0390D29E74F7F981602753844C04585EE77
      8E5805428D07B43517FF62811D28F8C651B7B892D8C942BF438D2F7E16B1FA2E
      035F1251C2342DE538CE6C007F03702792221D37396B5F720500BE4E447FDBB8
      F1C3B3354D68449DB7C797BF5688FD37E5274E5DF9EBBFF812F53F65A1351C65
      6270826D847FBCE2530F8F5DB66C45AC74D70657D9950B3899623D2560575CA4
      6E97F6DAF58F4E6C1C3AE5CFA990DC9D195BCAF9B5BD2CF4AFAAA1C5CFA2AEBE
      CBADAB9A26E2870F3700C08500FE0BC9B5FC649AEE74D6BEE63E20A27F8F4482
      CF2712967AFBED773A6D0FC36CD20F4C2EA74DF3BE751B937E378036071E769C
      1B30EE634DFB1A5835E1A6C28CED0197DA5F1F726D948022F54B87C3035D56E8
      7EE50CB351DFB8E0BB81C6A153FEA51BCE7F98857E970A153F87DA86A338BF16
      AFAAAA2300D702F8033CE70780939452FFD3D0D07C553C9EA0993367765A7FB6
      3FCF39FFEF3F6F64327E0BE05748BEAA766C8F96D703713DA4FA2C5812EEAF77
      855DB9846B33C2D7DB2B835C5AE87EE388A5A1D964ED9A7ED5754CE29AF675D3
      CED8A24AE83F61CDFF18120D8C5B0A33E6ABEB5AFCC081C3A4EBDA75007E0160
      444B9A03EF8403CD8D25A25F09214829F5F89C39B3B9B3767B6FDE7C06541C84
      5F80311CA0CF13B3C830311800D1D7C1FA6A4D9AAB89956012AEB7BFFEE4D250
      9BCBED85EE6B6ED8DEB5E68BB7BD328585F857006D36F7B4737EA534E34F6C18
      7F041CA72BE71742C4478D1ACA86A17F8292EBD59EF377E44611D12F344DBB34
      2F2F40449926060B01890628FC90945A7214B9F00410DFA529A73818ADF6230B
      ECAF3FB9F2F2F92DDB80515E3E3FBD54E0EA42F725E74B3458AFDCF2B2B04245
      3F00B0B8B52575F28EF9220BF16D28AEEB6AB69F8812B5B58D7CF060EDB9007E
      0B607C4B9AEE73C281E6F201CCB42CF9412814A8CCB4E5F8EC48027B7F747953
      E4F5EDBB94EE3B87356348E689414CD0EC58F5F8F71FDFA484E180846BEDAF3F
      B8567E0E00D47E04905E277455A1FB8563B65F5CB93E1E2D1CB318C0D56D8DA8
      C33BE6874CF403301F842DBACCB7B6B65131F324003F0330B9254DF73AE14073
      2732F34FEAEB9BC72C5BB63AE6F3191DDA2D74688358B4705E68C123D76E12D2
      FAA9D27C0D5DAC0AF859685F7CF3CA3F4D5CBAFC8DD890CA2DEEB4BF7E1CF623
      E9E71A00E1290153DCD2652B62747F7D09408F0258D0CE88DA87E4FE1A38FF2F
      A026E0E6FC8CF9D6D53529A554BE10E25E0037B7A4E97E277403771F337F8D88
      9A2A2A2A3A6D379FD964BD79D583DC5834EAFF01F81A5AED6DE9D86EFA2FD930
      BE0D299DC1B82A90490928DA7DA8F54761DCC6056287E3BEBFEE06983E09606E
      6623F281899E00F323A0C62E9DBFB131AA6CDB2622BA09C0752D69BAC3B9B281
      FB1411DD505F5F4F3366CCE8B49E2D7F9E19CD2B4E00FC1B00ABBB6E37ED3A38
      72567AADCB4DF6D71F5CBA6A901CE16B48ADFE794A4020F1D2E796B12D0A4683
      F005244740999C7F1B18BF04287AB40D278E23A1EB7A19117D3DF5BD9B9C2B1B
      B820807F29282898210465AC67A9850052BB00FE0580C62EF60A8C02D317A0E0
      0FFCEEA38CE9B9D94E7B89F39480ADB9CD677F5D493D00802E47F2309C4CCEEF
      80F98F08843681BACE37B5AB2F8C6414EF13BA30F20E97C7B5B92603F89A1022
      2C04753E37754B3EC00220F102B1FA6797AB02844B415496F8F209804BEC6F00
      B8364AC0F40820DD23F0B2652B068DF3035095272C00888683F0192477A2657A
      82BC0DD03F9088A1FCC1CB33A6575FDF0CA51498F96222BABC1B467EC43E3DAE
      33E64A665C9E0A64DA69FB7EF2D7D3811BF3E2E1867D7F11D2DEDF4510915262
      75E38C9BBF992FA4E50AFBEB67CE41BBD38107B712F0B66700C900F3420033BA
      70FE38803F80F9E0099B1EEA325F668610622811DD0E20E266E7CA122E0FC0AD
      0D0DD182F3CE9B1123A20EEDDB3864B2B860C1D9A1D35FFDD166801F4B1E2A92
      7155E092DD275D367D48E5061344D961A79E12B08FB81B19D0390C1657137320
      F3F091DF04E345C36EC6844D8F654CAFACAC2C9DF527009C9D05CE952DDC99B6
      ED2C7CEEB9550F98668B02B84DFB4ADD6F8CDEF6527CD5957FB88F9323AF896D
      D24A77EE2C4737174D5C6CC4CD77DE3DFFFB5CF3EFF33B4D0F6EB2D33EE2D250
      9BCBED85EEF54A609A41CCE774F1EE980070BF60AB6EC1C3D776A7528700B831
      1595379985BB9D2B1BB800801B1DC729D2B4A476AD53B9B51337D9F07F00F093
      6DD26A3BB223DB9F77F1033FAC2BA91931A38571BB9DF6951250B4FFC0ED85EE
      35EE8106E0A60210F305425A43BB9093AE07D352F9D961509A2F637AE94D2C00
      1610D119AD8C17992E973857B6706702380F00162E3C0FE8A47D0F8E3F97E1D8
      128CC7908C40946942773AA0CE4ABFF5BADA4E7B996BE5E7C0605602EA5614C6
      9FF70DD31C737117CE2F013CC9B714542D5E786EA8ABF48410D0341122A26B90
      DA43E002A7C9252E42445731B3BFA020923988080010DE03E3D52EE674C2205C
      08901EFA9F2D808BEDB4AF9580A2558F905602EA6E2B746F739F38632A9CCF8F
      806EC6E680E5B42E668DF76A8EFDCAA7A7E505983287975ABC78013EFEF82000
      3A0DC0BC4E8CB76DEDBBCFB9B2859B2F8498964898991F527E82908E29D8794A
      482B96B973A779000F8F7D752AE0523BEDA3277F5AF427905C4045EB0F078512
      9098E9A27933832CF4792C8CBCCC1B49D41BD3DEBE777F6DE9F4A34549A659B3
      4E0C30F36200A52E739A5CE24612D14552AACC9DF11F2F81FCDC500C39B0FE5D
      21ADED5D74EEE348A9595F1A4A8362C49BAE66784A4008A569810F67DF5AE2F8
      42677675E8842F5EFFC6292BEF718E7E4A2F059A9B63254AA9F9CCDCE9811D80
      EB9D2B1B3801604153532C3872E4D0383A690F257471C182B9A1535EFF791D80
      155DB46F587762F3B7CF5C1010D276A59DF611E729010D2BAA578D396BB8D403
      5332AE173BE68182C3DBD6D98182A39E822B046996658F07301D19AE2C70AE6C
      E14E314D7BE4E6CD1F670C5FA734C398BC61595C1AC1654CD4DC21ADD4DC0098
      676E9B735BE897AFADEAB4334196D8730F394F09387ADB6EB3B970EC54265198
      C9383427B1BEF8C0863D13371D3C6A8874C3D06DA57806924B801D2E17384D2E
      714399790E3363F6ECD9003AB7833F1C625369DABB0076B749ABD5C4A0D27D93
      2A272E1C72DA5FAA064B2CCC0E4A403DF54B87DA7751A17B9513CAB6F74D9962
      B3D04F41FB43358F180783B166EBFF7EBB8E14B0E50F77654C8F88EC83076B09
      40193AD155B8C4697289D389680E80FB945276263B08FCEF0E24C225D5205420
      3532EB6455A08893DFBD9FCEC32D76DA87DCE05602DEF8EAAAF88D7F6B0C037C
      621B436B7BB84783E3F7AD11F7D574E9FC00EC254B5E8D9595959512D1E9EDEB
      D1454E936BDCE9CC5C4844D5C8600789A2E180E95800BD0BC28DC44C9D2C0906
      004C0533F04023CA1FB80C70899DF60707B43B732D1B0A7DBCDC2D7F3EC82095
      0FD0E41643EB18EEAB9A411F75A75E66CD9A05221A0F60546BDE854E934BDC58
      221AB37BF7C1EAA2A2BCCEED605904B8BF0100DE23E64621AD820C4B829341F0
      FBA3D5265C64A7FDC41DE9005AA983DC5EE8E3E2A4110480E10086021995621F
      82B93E1D5FA6ABF452C63935B569A53BC60B8F3B6E2E0FC0B4B3CF3EE5FD582C
      91D10E343B01307F0CA2066259906149F00480C289DB4F301795CF778D9DF643
      642060D02A0119A30104BB508AED404245A1BA3ECDB7A1210AA554CA88528144
      DCEB34B9C4058868AA6D3B5DEA33F67CA114C377BD1E17D2DADB851E60849076
      E48E7CF8FCB11ADDB09A6DA19C84E698036FA77DC0A5AB192925A0DE2E56584E
      290175C7B4CFDCB529FE837B9A19D1C6306EE47C10E7037446D7BBFFB007418D
      E7FEF34B5DE63B73E64C08217C4434AE07C6EB71BDC011616C2C96109148286A
      9A56A7B3F89F9F372B50B26F8D7368FCB9FBBAD003141866E3C2C7FEED957789
      655D2C6F78D5C2FFB9403DFDE39DC08ABC36E9214BEC1E5D3FF9DBC404D4DB7D
      9856025A6E28F4B172C4CA28ACFAD87CEECBABD4CBC18253116D580CA2B3019A
      0A4611314784B4B42E76FF1D10CA41305A79D47C99394844B97694B7EB396694
      46A30944A3715EB7AEA2E5FB365B848D903166EBF3CD1B177C776F17F1010AA4
      EEFF75CDC8D3634AF31D6412EF3D7DF7F637E0A8E5F873C3EED2BD6F2AACBA27
      2BEC1EDD7BF2A757BE1C002ADD01B45602B6888106BAD0C7C2698EA9FBE20DD6
      935F5B37591981DB005C01D0C8D4F75D9D2F9FBE2C0087D52DC5C0435DE79B7C
      1251004069FA33373B4D8E71439552BED69FB5B71726613FF797AD71AC6B38D4
      21AD2376402C8C7CA5F9F299683880D341F42900DB61E0EF35A3CB1E283EB8AB
      A6AE748CC1A4B9D6EEBBC9A58F06B7918B4A40DD8EE9352367F0F35F5C79B932
      028F00F82A80D1E8BEF3038025A4D570C364FDA8F956545440D7B502222AECA1
      F17ADC7172CC5C04C097FE9B4CF6426B6B00A001C9275E32ADA3DB8101E02462
      FE11881F7AE59647CF0935565A91FA3D717FACC67576DF43AE8D12303D024887
      04CB5A45949096513FEC245551FEE34FB3A6FF2752B3FC3D68F434C7A1C6035A
      347FD451F3BDF0C285BEFAFAE682D686D8D9E516A7C9258E8802A9D157D7AB34
      42078026243B00BD077600212D1DCCE735178E2F7DEEF6D55FF1C50FBF9A888C
      00DECAC7D1F2759B7FB4E2723126201BF9353BCCD517FF623E6BFA0F70ECCE0F
      214D32AC26CD1FAB396ABECC6C28A5C4403BC320E50480F42BC0D1567D6C00AA
      87CE7F84D3FD5395A6DF9308979E044EEE937387DD7B4AC0000023AF7697F5F4
      1D1B86B2D0EF42728D3F736376A3D11D5FC479644B73A27CD1027495AF10C294
      52D9003A2608573A4D2E7104406CD9B20B679D757217F64200C0C7ECFC47B899
      00BE0EC61D81FFDD61E29F9F1F70BB3F5E2E0DB5B9DC5EE80E5A7C56F65315BB
      E28E2F740980D9DD6CCCAE1A9D63F9A34CEDBEC3385AF9D6ADDB9AC0913994B6
      69BAD3697289232232E6CD3BBD4B7B11D206B143C7E9FCE91CAF00D1ECC4ED13
      812CF18FAEB8F2F2F9D9AF04BC66F91BF1A50F3685015C94FAAC7B8DD935D7AD
      D7A171E34AC10C0DED3A00173B4D2E7124840829A5BAB497659F1982C09F7718
      8E2F44C7E5FCC9AB84A0165F7AF6F48A4468A8C1245CEF1FEDB99C5302DEFE97
      430CE66200A7F4B031BBC5752D0346FABB963F72B9D3E4122788E013A26B27BC
      751CF9352761F482F38398A13989991FCDB8B1D048345AC802FF4027C37E2087
      6202268FF5C21024F5E1FDE6FCE9F23173CB08200B9C2697386266B97AF5075D
      DA4B5351C49046501DE5B090EEDB8B7446D4974CD35E58B521AB8288E47A4C40
      3F00D19BCE2FA4D5ADF251F2C8AA81768641C949A99C0913467439575358D56C
      9BC142B3579C5F39509AA11F1E35CB36FE5479D43922B8C73F5A6E0539171390
      0130A8379D1F00D46787A29B95AAA562D5258BE372A7C931AECD2B6C67F6F2FB
      9D6C32E9AA435AC7BC241880EDCB67C70875992FDCE21F1DB9DC8A0928A40521
      6D12D2A4DE727E212DF1E91303472DDFA14375104204915E6BCA0EA7C9152EFD
      1E0B20B3BD88276B00B40DD47AFC0F8B23E574BB7FE47C4C40F5B9A108361FF4
      2535DDBD33D1136A3CE08F474A8F5ABED34E3BC14F8440F2CFB2C26972896BE9
      00BAB217A5196DD3EAE739229771B9773AF067A61801DD8A1A2C8C5E71FE9E28
      01956223A54B47A6CB654E934B1CE1C82B40B7DE817BD3F9753BDEAD7C07DA3F
      3AE1724B0998080F138E2F227B6D96B7074A404D1309A5D881A7041C088E0068
      35350DC81816AC15DABB734404FBD6E1C8F60842400EC4040C351E30E39152B3
      BD78A7FB8D79EC4AC02D5B769B8585114F0938709C7EF2C913FD8984D5A51290
      892094ECB50962C36CA22B674D08220BFCE3285CF62B011FDCC109DCDFD87BB3
      BC3D5002161646C0CC1A51DB845DEE34B9C2092128D8D531617DA004043153D1
      A1F7828E2F1C4716F8477B2EE79480E2BEC3687FAC417F4DF4002D3A004F09D8
      FF1C1191A169FDAB04148E29FCF15A5DB3E359E11FE864D88F5C52022AE13BF6
      C63CCE59DED404A0A7041C188E98596DDEFC71972737F5B61250281B56A0D07E
      7AED0E4F09E826EE581AF3789580ADF6A25396384D4E714A29595C9CDFBF4A40
      A1ABDAE1A7263C25A0AB6EAEB76779BBAF0424A23673006E779A1CE288794094
      806CFB3D25A06B6E6E2095808D8DD17450504F09D8FF9CA704F4948003AB049C
      366DBC8F087E784AC001E1D21BB13C25A0A7041C1025A0E3482339141D786718
      849CA704F4948003A7041482F4499346450F1DAAF5948003C31100E138124208
      7F5791813C25A0A704EC5525A010A43735C58B57AD7AEF5C669EDB7A3B704B9A
      EE749A5CE234665EE0F3E90D4D4DB1F7F2F343954AB109402D5DFA5A0BE42901
      3D2560AF2A0185105A7D7DD32952AA1F0138A3F524604B9AEE759A5CE23421C4
      4DCCB8C6B2EC770E1F6EF806116D9452B6009E12D05302F6EA444FF2C91FCD97
      527D07C0F900C26835130DB8DE69728D1348B6C142003F504A15089134694F09
      D83D2560D69F0E9C5402B69A19EEC3595EBFDF97A8A969381FA0F33AB1C98176
      86C1CE2D24A27300BCD04E0928FA4A09B8A87C4CD68881DAF979CBE9C09E12B0
      9B4A4022D88D8D511BA073917CEAB44DD35DCE3018B93C00F32C2B014D13044F
      09E829017B5309386EDC887873733C02607A8734DDE70C83959B1E0884F299D9
      53027A4AC0DE5502BEFBEE87CCCC2100637B68941ED77FDC784DA362803C2560
      66CE53021E8B1230658479000A7B68941ED77F5C3140054250CBA11D9E12D053
      02F6A612303F55A66C7086C1C8194A7170E5CAF73C25A0A7043CF646CFA40404
      1042F21C80960F5CEC0C839113524A6DEAD431E8DB39224F09E81AAEBF9480A9
      CB47DE21206EE6045223B4F4E529013D2560AF2801B76DDB83E1C38B83E93DE8
      59E00C8391A3548C46009E12B033CE5302F6904BE77BEAA927F8534F7FCE1267
      18B41C337B4A404F09D8BBB3BC522AC1CC716696C870B9D1190619A70098AD64
      C29E12D05302F69612901C66D420B994D2314DF739C360E46C226ADAB9F300E0
      29013D25606F2A015F7A695982996B52F9B74DD39DCE3018B904808633CE38C9
      53020E1A25A04A0ECB84347BCDF93B5302CE9C39134AA9283357F7D0283DAEFF
      B86AC3D09452CA87BE5302B2A70474D1CDA9CF0E45B87E8F24E5A8BE5402A6CE
      008811D1C73D344A8FEB3F6EAFCF6758CC7D1A13300E2809E2ACF08F765CEE29
      01AF9C353E9857B7B39149ABEB4B252011C1E7F3C598797B0F8DD2E3FA8923A2
      9D8180BF8188FA728E682F8862FE781D9005FED109975B4AC05864B89E5FBBA3
      AAF28485154C34A5878DD929D7991270FDFAF5282B2B03116D262213C9C914D7
      3AC320E44C8037EDDA55191F3BB6B40F9580BC4E28337EFE435709DB9FEF7AFF
      C05126063BC4B2737BA1DB73D208385B7FFBAD3A26F10C8078CF1AB3532E634C
      C077DFDD0E21C43600F580AB9D613072B5CC5C919F1F6AD36E42DA20767A6B82
      780F404BD42DC390EDCE5F5E3E1FE5E5F3B35F090850C2F8D37ED8FEBC57005E
      0AD065DD6CCCAE1ABDD3D7A1F2F259FE68347ED034ED2DCC5CDA0DA374BBD3E4
      12F73E33EF69FD7D2F2B0115807F0CDDBF6E73D982EF84A41ECC12FFC8712520
      0065FB0B01A87A003F01B0B5AFC4404A295F381C3CCCAC5622C3E51267188CDC
      9B9AA635A63F4BB7DB17C6915F73E27A2F4C102F138EFDBFE73EF9392D5B9DBF
      F52D23574E075EB66C0570730480026E2A582394FD0DE198DB8FC3F92528B9D6
      DF59BE5BB6EC8A33E3550075DD30CA4E2F8FEB75AE16C00AA514D6AF5FDFA6DD
      EA4A871B20EDA0D27CF163767EE6D78593F8B7AB7E3DB5BAA968821F6EB1FB1E
      70EDFC3CF74E07BEEC7767E2EAD386D325BF3FF7B548DDAE2F836899D27CD631
      34BA026069D2EC34DF61C38A006063EAA72BA3ECF4F2B83EE1DE554A6D6ABD07
      00A976334343A4A307D631D1AA0E691DDDF9A360BE5F73CCDBAEFAF59C0FEB86
      4DCF4AE76F7DCBC845256079F97CC4F24789FA61D38289C850DF857FBBE64D52
      EA334CF806807700447BD0E804862E3F5B82CEF24D195D1D33BF90AE279739C3
      60E3148017344DABF7FB0DA09DBD58C122D3F187EAC1F821C06F21A580EBC20E
      18400318CBC0B8359068B8E3AA5FCFD853573ADE0F22D7D9FD31706D94803ADA
      2A0125B24C09D89E63D2EC9A1113AD51DB5FAEDA75F295BF03B4C7C0380384B3
      89D5499A638E859227B066E465783D10C23103D74D8B04AA47CFEE34DF993367
      02C08B00BE4C44138EC3783DEEF8B95DCCFC320084C3C10EF6A284AEA41E00E0
      5400DA67C0B882A02E118E39492847534267A5190E133500D8036013809500D6
      CD79E9AEFA21956B03B5C3A764ED93BF1DA723A9F66D5102A65701D242207661
      A18F89DB75CFE7017C9E01549DF0AFBF7D4E28E745297C45F1F0F0A1D563CFBA
      4769BE4B33BC1EE8C1E8A102335894597E2C0844B45D297E05C0978EC3783DEE
      F8B9178410DB4B4B8BC834EDCEED6559210060ECB71FDC454ADE2B8DC0234AD3
      0AAC6091535F32D5640A2830DB8088015AECA4777ECBD3DEF903350E191DB47D
      1157D8732F726D94807AEA970EB5EAB2421F1FB7E9492194ED37120D56E5090B
      0F1C3C61C1E12EE60674CDB1F2C20DFBACC62193EC4CF9FAFD86A8AAAA7F4A29
      7515801264B85CEA34B9C21D62E6470E1C38EC14164642389A1D54FC5510CB80
      6E35C702B1BA86B32AF724F684C3FCDBED8D6D3940340C1DEB5E7BF694803DE5
      38A0846E38FE88DD387492C9249A3B18DA917742DDF6E5071EDCC16657A7035B
      96A30702BEB5B158E279009F4527974B9D2697B8E7755D5B7FF2C91343CCDC2D
      3B601286EDCFB76D7FBEB9A4685CCE8C78076D4CC09E70C236133BA75FA30034
      B5BEE77613427A22342420EEABED72BF3733DB1F7DB4AF71C488217F21A28B00
      0C6F93A67B9D2657B84A00F7959414B269DA59617F2EE4724109D87DCE0A1529
      A50700467DFA3CDF4E66830D0615B536B94CE98D1A550229E51A008F11D19D69
      DEC54E934BDC63E170E03DCB7202C812FB730397934AC0EE72CB972C476ACAA3
      0E809361294800180262E0BE7897E9AD5BB70E42081BC09F006C035CEF34B9C2
      6DD375EDC16030C0CC3CE076954D5CBA9A912B31017BCC250DEC30315B425A7A
      A77A004209A44E790DDBF868E929A5108D4637E7E5E5FD9E88FE2BC5B9D16972
      85B388E82FF9F9A1ED524A09B7D895CBB99C8F09D8ED0842D28690F661214DB3
      0B3150293415F8F77F399D8E965E696931BEF5AD1BD8EF371E07F02AE04AA7C9
      256EB9DF6F3C961A79B9C6AEDCCEA5AB0FB9AA04EC2EA73E3B0479351FD59374
      CC2EF60A8CF4C5EA42EF9C71E251D3731C291E79E4D5507E7EB85108BA879977
      23C39505CEE5766E8F10F4ABFCFCF02129950917D9551671B91513B0A7DC15B3
      4F08E6D5EE8CB3D06A336F14522323F5BB8730A8DBAF43522A6918FA0A66FE15
      BCC0A17DC12588E8777979A1B798D9242257D9551671B91513B0A79C192C3204
      CB66A5FBF77521062A50BA312AAFEEE36EE7CBCC8944C292CCFC57667E18ADC4
      5559E05C6EE718C0E33E9F7EDF942963630078E9D2D75ABE77835D6509977B31
      017BCA29A13BF1C8B01A26B1AB83A1B5AC0AC850223C6CD43FD625129A93E876
      BE15151520A226003F06F0069015CE950DDC2A4D133F5DB56A6DF5EEDD95FCF2
      CBCB5BBE778B5D651137189580AD9ED442246A46CE5460DE8D5646D86E493060
      068AC68827AAF1CA4DAF012B82DDCE57D33448293F06F0EF44F457005301573B
      97DBB9AD42D077D6AEDDBA75FEFCB3F0E28BCB5ABE77935D6523070C32252080
      84D2FCE9E3C43E4EFD5D20831E601233198069F724DFC2C208842062C6BB7575
      4DDF554AFD12C05864B8B2C409078ADB03F0B74A4B832B67CD9A82152B8E0462
      729B5D652937B894802DDC8D00401F016826E640867DE153C19407426D4FF265
      6621250788601414845EAAAB6B2600F702188176579638E1407107017CCBEFF7
      3D7FE850026BD6AC6B53CFDD6D0F8FF3948099863FFB88B9BA8BE020E3012A15
      8E754CF932C30E85827129E533005E6A57CF03ED5CD9C0BD2804FDD3346D5EB3
      666DC67A86CBECCAED5CBA9A31689580007C893A6876A2C9F6176C07785A063D
      4021044E529F2CD982478E2DDFA6A6286B9A66035803E0A654DDBAC1B9DCCE39
      CCFCB6946CEBFA91B754B7DB959B394F09D88A5BFCB74B68F103974ACD896FEF
      420C1422254FBF6ADEC800B13AA67C5F7BADE59D752D801AC015CE950DDCE154
      9D61F5EAD547AD67B7D8959BB9743563B02B01018844B82418AEDF23C0785F69
      BE44263D8026CDB2CD73BF56EC4B3458C79A2F334329B503C0FB2E71AE6CE036
      01F8B827F5EC719E12B0677A00CD27ED40A48289EAD0EE3AB22AA0A61F9C30BF
      F8853737C4013EA67C0D43C7F4E9631B89E8ADF46759E28403C631F3EB4AA946
      22728DBDE410D7460998B331018FC63DBCA539F188F0ED05F0215ACDD0B75E12
      549A51D23074F234715FEDFBCB96BD7ECCF9D6D5C50C4D13ABA45475CC5C840C
      979B9C7000B9C3005E1342A0B030D2A37AF6B86E71835B0998E60AFF7B2D10D3
      1AC068595FEA440F1064A19FA91C1FE16F0DC79CAF65397E4D139B98F9C85A56
      BBCB654E3890DC3A4A1EC0DAE37AF6B86E71835B0998E61ABE391BB8BF81919C
      A18F137330C392E0D9F0AB21000E1F6BBECC6CAF5EFD41E569A74D7A8188CE47
      F23DACE572A1130E1427918CF2DB58581811CCEC1A7BC9452E0DB5B9DC5EE8DE
      AF045A4FCC07BBD0034C05F86421EDE3CA77C68CC920A25700EC6A5DDF2E74C2
      81E47632F392B56BD7C273FEBEE7CACB73E274E063E7FCF106688E5569F9C31B
      009E90510FC0B4E08E3B86BEBEE58C73024AE8C794AF520C66FE4808F11280AF
      02AE75C281E45ED475EDE3458B167433CAAF3BEDCACD9CA7046CC59DF7E8A7C4
      B53F9FE41856D33B2C7495313E0078E163DF7C66B46E361DB3486AFDFAF51042
      38001E0350ED62271C28AE0AC0E3252545C273FEBEE3D2CD81C1AC044C734AF3
      051A4AC6689A1D5BA9C225554C34BC434D2527064F692E1C57367CD7C697F69C
      B4C0061FDB92A010024454A1945A06E07AC0754E3890DC2BC1A0FF03CBB273E5
      182E57719994807ABB0FD34A40CB0D85EE0FCE0A14598E2FF43E93580BE01368
      75B55A15C84F844B162EBD75D9F375C5A354F39DD38E395FBFDF90D5D5F50F2B
      C517307331325C2E77D6DEE66A84A0472291A0ED385275A7DD8E56CF1ED7A512
      10480607199C4AC0D69C63044DCB5FD8046049EAFE9335D56E49D0F18516EE1D
      3F6B4C73FE88E3CAD7B21CBFCF67BCC9CCCF22C3E57267ED0BEE855028B0564A
      E5397FDF739E12B035278DA052BA1F00BF0A601F800C47478B49205A04A180BF
      458F395F6676B66EDD5DC7CCBF07B017EDAE2C70D65EE500EC1542DC170E079B
      98D9F5F69203DCE08E09989123DA01E0F52ECE8D37005C0DA5151A56FD71E53B
      61C2084829D701B81FAD465B6E77D6DEE7A088E8A170D8BF8E99BD28BF7DCF79
      31013BE50C4038B649CA7956482BD6C579016782F81CFBD691389E7CD7AE5D07
      5DD725803F23B5EBCDFDCEDA171CADD334F1D7D75E5BD98C4124431F60AECD08
      BFE39A973B0BDDA7DCE2F3CFC12BAFBE89E13F7A616CEDF0531F579A7F4EC625
      41A51E9DB4E181AF9CB0E121DB3142CEB1E63B73E64C101198F92A22FA331115
      026E76D65EE7EA88E8B6B56B373E71DE7967E0F5D7BD705FFDCD01ED24A9D950
      E8BEE09884F8FB8431C1315B9FB3769EFAE902E90BCF4F9D11D8E6226608658D
      B4028515B35EF9FE874D43C61FF36AC929A74C45494921398E3C20A51C0A6016
      3377DA210303EEACBDCD2900FF2704FE6FE4C852F9D65BEFF469FB7A5CE7DCC4
      89E38F8C0006A312B03D37A47293F9C4BF6E1B2775DFB300A6A0D5D57A6E00E0
      87FDF1BA2F38462866DE3EF1B8F2D534A13534444B6DDBF90380F3D1C995254E
      DD6D8E999701B805C0FE8A8A8AE36E378FEB3EE72901BBE034276E4A3DB01DE0
      A7DA544ABB894169842F8C168C39D70C16037F6F3EAE7CA554F29D77567FC4CC
      DF03F051BBF6187067ED036E3B80EF11D1FED6ABCD6EB2835CE6D2CD81941250
      4B0F05704409989E2D744DA1FB8B8B168CE69DA77E8A01AA01E1220005195605
      820022207E09CC6679F33BC7956F49C9306E6E6EDE6B18C661223A0F40087085
      B3F6F693BF1AC0BF8542A1576CDB4645C57A57DA412E72EDFC5C4FFDDB22041A
      543101BBC1BD07C63FBB58120480C560719996688661361E57BEAB57AF412814
      02113DC6CC3F07600EB4B3F6016732F3FF93523E1E8D46911EFABBDC0E72864B
      3707BC988047E16E2980909623A4F5A070CCDD5D2C098640B8838DC0F850D341
      DFF1E49B5E11504A8D41323A518B47B9DCA97BC229221A298418AB691ACACACA
      DC6D07B9CBB551026A13278E271CD1033818644AC08EDC7998FDF2B729AFE1E3
      A643E3CF2D557AE04CA5F92843E0D011BA1D73F26B3E5A1D6CAEB294E6EB51BE
      5555B518376E1CA4948544743D11FD520871051119405638754F3803C0994474
      9E52CA62E68F6FBCF14273EBD6DD4177DA41CE720E528ADF65CB56B47400404A
      0CB46CD90AECDCB9CB6D85EE478E442C7F64B0E8D0FB62DFD44BF724C2C3E631
      D130B4BB52AF0704A8C955E3CE5ABFF577DFFEA0E09D43FCD6637FEE56BE7575
      4DD0342DC0CC0B88E86700EE20A231486933B2C4A97BCA11801144B498884EDD
      B0E1A34621A82A18F4C78510094D13BC64C9AB2EB1839CE4D2737B0C003B77EE
      82969A186869A5C1EDFC4738C7177146EE78F5C0CE533FA581A81CAD34136DE7
      068CB0ED2F18818DF6B283A36735E1E99F75996F63635445A3091DC0E944F45D
      00DF4BFDDF48A7EF1267ED4BCE20A2A9002EB42C7B54341ADF158B9955D1689C
      2B2B2B5D650739C8794AC0EE722BAE7D4839BE7009881E02B008C8B451881418
      BF00D47701B2CAFF7E45A7E9C5620965DB1252CA4B89E85E001300D73B6B5F73
      8C6498B407013C40443B7D3E9D43A1806BEC205739C0530276C97D34E3068044
      0CCC5520BA8098C31956050884E900EDBEE696C2F7A824408E3FD2E1DDB6BEBE
      099AA621F5FB3400D3A895E2B01F9C3001A009402311D503A862E643489E5AD4
      94FA3E06A01940238026226A4AFF0D3337A7BE37919C444AAF271F4FF9084011
      807300943373C071E4BEBCBC900990CECC837249BA3F384F09D81DEE6F0D00E9
      0629EB2742D9DF20E5882E8E13FB5048FB96EB7F3AE2DD43E3CFF603D469BEB3
      66CD028052003F46F2ACE2401F3D599B01EC01B09199B700D8414407344D6BD6
      3411574AC56DDB89333388485052DFE003208948699A308410A494B21D479A48
      2E1507004452C14C8613D178223A09C07400639839820C23CB6EDE870D601311
      3DA469E269C3D07749A9F8EDB7DFC90E7B7139D75E09D8BE03A0D41FFBDC54E8
      81E46E1A578C0776D5A0F8676F9ED83464FCFD4AF39F9171A310333427BEB2F8
      C0BB5F3DFF1FD77E583D668E454AAA65CB3B1E2AA2EB9AAFB9395E9C4858B732
      F39D008AD1C9750CCE6F33F37600AF30F352001B01D444A331F3D45327231A4D
      F8A5943E22B2F3F3C3A6695AFCCC332FB7A473C51597201C0E534D4D8D9F990D
      22B28B8AF2CC78DCE4A79F3E72C8F18D375E8DA953C7E2ADB7DEF33735C50B2C
      CB8ED8B63399991711D1C50026A3D5F1F3C7701F16335730F35F013CA7943A24
      84407171BEABED254BB8F4CA1FA8558F905602FA901CDEB9ADD003C87120AFF6
      63EDE5CF2F5B98080FFB3D1395A2DDD576AF009E20C83B003A68DF3A3A63BE42
      9075F870BD04E87222FA3E924FD12369F67C83CDFBCC7C1F333FC3CC7B8848AE
      5FBFBECFEB8F88EC60D01F3F74A8964DD3D2344D1BC7CCD710D1E7004CA65637
      720C231D3375A0CAFD44F45C24123C1408F802522AEF21D503AE9D9FB7C404D4
      DAC90375B412030D74A1DDC391A1F480D33064FA96A621E37500E722E3AA800E
      A5074E947A204F09FF2A5CF1EF093CFDB34EF36586C90C87191F30F39B008600
      9888A453B594A51B4E530FE0F7CCFC4DCBB25E1642D4BDFBEEBB5C5959D96FF5
      67DB0EAF5CB90A070F1EE4D2D2D2BA4422F196AEEB6F105109114D02A01DE36B
      8E4E44638968318079B6ED841D47D60402FEDAD9B3A7C59B9BE3FCC20B4B5C66
      2FEEE35AF9B93FC52BB4EA00341C9107B68405F396048F704A33125BCEFAB254
      9AEF7D00E341740A90715540003815843088DEF15D74BB39EE83A73ACDF7F5D7
      DFC48103073072E4C84344B49499AB886832111527933FAAD3EC02F06D21E85E
      22AA7EF7DD7771F0E0C101ADBFD34F9F8EC2C23CCACF8FD4398E5C25A562663E
      0DC9D165A6FB00D06567A7277512542EA53A371E4F0476ECD87FB0BEBEB971E4
      C891FDDAD96539A721F99077004F09D8B355817BBF065C7E5702E0F740348B98
      C774B15740033003401E98D69CBEE23F95191A9A71D83A776E19A64C1963C5E3
      D67BB62DDF6666C5CC630184D1C995729AED44B8333F3FF4A46539CEDAB56B5D
      517F4AB1508A83524A7F20E06B8AC7136FA48CEECCD4DFB6BF0F00DD7E3DD000
      8C00E87C249766873073F5F0E1C3EB4F3A693C3734443D65A1A704EC43EECAEF
      4077A2B5006D17D29E472C8BBB5815D08979A626CD110D25276E3CE99DDFD525
      C2434DDD8EAB252BDE6E936F2261899A9AC620005F2412D81F8D265E66E67700
      F888681480609A4F394325807F993265D473D5D50D58BD7A4D8FEFF792B34F85
      3F5E474A3382C46C0865DBA1A683714D59FCF2EB6BBAE402D1C3714D59FCCAEB
      ABBBCC9799CD44C2B298791D11E5019883F404D4F12D6D0A00C3009C47441711
      D198AAAAFA98A689865028108B4482A6A669FCD24BCBB2C3AEFA87EBA0046C3D
      0908C07BF21F8DBBE8DC9908C46A486A81C0F2CF3C7175223CEC1EA5FB4B33AD
      0AA446080A44CF31C4B703F6A16D51FF38E073055DE64B44AABABA0E9AA68500
      9C05E033002E20A2114986BF1708F87F61598E5CB326B3F3EB76DC9A726847E2
      9D39B7F09A057711E017100418018CF8F0251AB3E5D9A06E450DDB1FB1F79D78
      69BCF2C44B1876FCC84D74C2ED9F7C71FCC08CCB259A4DC64D816ED55F595919
      9074D83F01B8AC0FC4458CE4E9424B98F941A5D4DB23468C68DEB76F1F366DDA
      E47ABBEA4F0EF094805D729A264CBFDF979052E285179676CA096919F1C870E7
      CD2BFF7C3D6BDACFD16E192FC3DCC05B007F07F0BD0176B8FCEF9775AB7CB367
      CF0233824498C18CCB908C17F0230087D7AD5BD769F9889531A47287F9FC5756
      5173A4E82430CE026102D2B10698A1DB514D485B539A0F8E11B49944070FEB82
      33C15C09A24D205131E1BDC70E4F7FF357FE447888AF33FDC3E9A79F0E5DD7C1
      CC7388E85100E3813E133FD5017803C0C300969BA65573C209A3118B2582DEB1
      634738A0930EC0ED85EE2B8E88029A26846D3B5C5FDF3C1CC0D9CCFC26117D5C
      5151D1697A2376AE883FF883661DCAF922887E0CA010C8E8FCE92C7783F17308
      7A3076537EF315E7CF0B2921BA5D3EC791AAB1B159C5E3F184611858BF7E4387
      FB15D2367C8906EBC55B5F9BAA34DF57005C02A00469D55ED7E53B621C47E718
      4033316F3112F58F97EE5EF5D459CF7E657FB4608C49ACF8F9B737B7808B16CD
      87A669E43832D8D0D0FC6D66FE0FE68E4AD496BC7B67841003B09E991F330C7D
      5924123CE0F7FB4C21C86466CED4B9BBD94E7B991BDC4AC0CB2FBF10BAAE5322
      61F9A2D1785E2C9638514A750980CB9114B23CAA94BA530851575494D7797A37
      3E03807C60F52510FD80988BBAE15C5162F5445ECD8E7BCF7DF2B31F698E69C7
      F3869B425AEA9515EF1CD7FD0A691966B0D879E3EABF5DC09AF19F484A8E5BAE
      5E74FEF69C0DA2379430FE63F12FEE59FDF2B7EF026E2AEA503E4D135A5D5DD3
      48C7910F13D10C7472F5C1EB810D600780E798F911667E1F80B57EFDE08B48E4
      290153D7BC7973A1EB1A2512D63029D55952AA4F32F342240372A4EBC502F073
      4D133F2D28881033775E2FF7D7034237C8B6BE2094FD236239B41B4EC3425A1F
      9294BF03F0903FDE50DB54340AF8EC9063BE5F6269F8A371EB852FBE72310BFD
      37004675926F5F387F6BEE3D307F194C6F4230CA1FBCA2C37D1886885755357C
      0BC04F53DFB5B2C8BE0D4A82E4E4E9CB4876EEABCF3BEF538DDBB72F23D3B407
      D3EAC1E05502CE983103524A320C6338115D08E03A0067327341061B6A24A2EF
      1514841F1042589D1D5FF5B95102B3F62B7AE0EA5BC39BE67DFD3A333CF4FB4A
      F38FE9A6D3C499E855807F0760058078674ED39DFB2DD9B7DA7CF4DFF69CAA74
      DF03004E3C4ABE7DE1FCA96F7935801B3527B17DC1C39FEA701F75754D8A99A7
      13D18B00C6B6A4D9BFBB13EB01BC09E0315DD7DECCCF0FD7E8BA662175724EAE
      AD1E0C7A25E0CC99333162C4085D08314908F13922FA31117D1EC089CC1CE8C2
      88FC00CA4CD3DE25847837164BA8952B57B5C9B7A1649CD832717C30D87C401B
      BBE5D94D3B67DCB89185361DC9D1C491B43A771A03C014802E06E324101A2B27
      5D5035F785BB61F97D3EA5F91C16DA51EF37D85C653D7FDB3B01C71FBE078473
      BA916FC77BED358E460344F9351FBF36EE83A70DA5F9DAB4473C6E02C99D8633
      009C92AAE796BFEEA7ADC901005388E822669E1F8F9BF9D168A2321A4DD447A3
      09956B710906AD12B0B6B61123468C08105119117D1DC08F841057A5A2EFE8DD
      34A23033975996BDADA4A4647B4141013A539EB1D01DDD492464487C5437F4F4
      B7018C06E10400A21BCE1504D129C4B89481B26DB33E63548F39EB502C3CACF6
      D0B873D486077E99F17E89D97EE98DB571F981B806847F412BB14DFF3B7F0B37
      4E7312ABA7BF7D6F65225CD266443966CC1828A51C222A0170613F6F896ECFE9
      0046029807E022247734360C1F3EBC66CC98D14E381C2066CEA5D783DC5702FA
      7C467CDBB63D4C440544B49088BE03E03F009413D19014DF53232A24A239CDCD
      CD5BD7AF5FBF73CE9CD9F0FB7D1DCAA7349FAA38E767800F87C0580E0213F3C9
      425A816E3A5790584D75FC7917440BC79E573B6AE6C8C692132D5C795713AEFA
      7773EAF80938EFED87A9361C0A28CDF081C87E60F9EBB15F4CF84621C03F011D
      19FA0FA0F343482B42ACAA87EF7AFDB550C381B81D286839FB6FFFFEFD18356A
      14882088E82AA496260738788940722FC6594474198093009852726330E87788
      C801600A416AE9D2DEB1D301E2DA2801A9BC7C7EFA78704E7FE8C2427773FD5E
      334DD3321B1BA325001613D1A701CC0590DF8B46B48D99EF2C29295CAA1477B9
      AE1CBEF77D9072828E2FF249A9FBBFA534FF295D0418CDE45C0CA016C026006F
      0AE5BC5378E8BD8F86EF7CA371EAE697EA9F5CF57642DC570726B10884C70114
      1C25BDEEE67BDC1C885ED5ECD8554AF3D5DBB78D69D36EDFFAD60DB8FBEE3F8D
      731CF91C80535C1AB9A811C06A801F65C60BCC384404CEF290E671B47AC867BD
      12900801218426A59275758DC398F10900D7A7DE2F5BDEED7BD9383E22A2BB8A
      8AF296212977EDB47C4C9AF025EA033EB3515B71CD83E31B4B4EFC1293F83452
      7A81963CBBEF5C2CA41515D23AC4A47D200DFF46266D0B92270A7D06C09D3D4C
      AF8F3963070B711E98F7E3E6C276ED46FE44C22A88C7CD3F30F365C7D91E7DCD
      2598B11EE08799F959C330F6EABAC8DAB06540962B012FBC7061AA8DC86F5976
      A0A929365E4A7509335F4B44D370FC1B4EBAC3ED27C2F784100F29C556571B71
      88D9BE72F9EBF12FDF5FEF0763319273117301F87AC1094D00D1545E21F738BF
      0F4C5489E4BBF547B8B9A0E39C09B3535FDFFCFF00DCD10BEDD11F9C0DE00300
      8F0278B2B030B25FD735A19492CCEEF18F9E2801B32E26E075D75D86A79F7E09
      F7DDF797706363F49478DCBC4D29BE1BC027533AF936F7D487C691CFCC73A554
      09009B468E1C6967DC924A94D832713CEF3CE57A071F166CC390C44B20EC27E6
      5142DA25470933763427D491DC2864B8CCF901200AF003006A3A3B3EEDC0819A
      98AE6BB38968412FB4477F701A80E100E613D185A6690F334DABD271E441CBB2
      E51B6FB45D1D828BFDA8BC3C0B6302CE99331B44D09971B252FC19009F64E6F1
      682726E967E36806F047003F07B8AAA828FFA8F731EEDBFFC0F03D1BC587332E
      3B311E19768DEDCBBB5AE981A9DC2A34784B9EEE73EA9E7007413C5F73AC6D0B
      FE716D263DC03788E8BF07A0DD7A8353CCBC13C93D070F29A5B613917273D8B2
      F64A401D6D2F579E0E5C565606C791A4144F007013801B004C60E64E1DBF8F1B
      BD3D17017027339F4044DFD7756D9B944A67E6CCF7BBFE4F82A41338F789A7F6
      59C1C2FF5E76C3330F30E85230AE0561462A4DB73A758F39F9D912E01F1DDB37
      558FE99527EAE776EB0D4E009884E40AD37544F42080874CD3DA150CFAFD4AB9
      6FE351FA36522C5C7F3A7059591998395FD3C48D44F40B0057231904A2D3F98B
      01320E41445389685E3C6E3502BC6DC58A954D679C31839F7DF6E5CEEF978461
      FBF31CA5190980EB6A4BA7AD05E9CF82781D8018310A85B422A41CCD8D4EDD4D
      AE5993E6FDD7DE30AA399E37A2838C7AC48811003097882E18A076EB2D8E000C
      21A2F388E87CC751A414EF0987034DCC9C2012BC74E96B9DDB413F3EF93B3B1D
      586F7503AD4F07B6FAB230DDE1CACACA404460E65388E83BA9B55937AC1777C5
      9DA494FA752C669E525656F69B2D5B76EE292B2B43A6DD84E9FBFDE8377702B8
      9301D414DCF3CE334CE215024EB403F9F32C7FFE5CA5F9CAB85D5010C0F5CE0F
      6246A47E4F20111AD2A17DC78E1D0B21049452B97414BA4644A701F8452261CD
      8FC7CD9FF8FDC14D969568015CF0E4F7A7FEEFA0550720523F12AD94800355E8
      99336782997566FE0411FD88884E7671A3B7E1905C87FF3A803385D07EAE945A
      326BD6AC4477EA65D1F9E7825FB94BE85654F8E3B53B4BAA0F6C7DE45FD7FFB9
      D9171E0EE69900CD4EBD229C48CCC5425AE1E39C40EC63CE2423DEA0F9120D76
      B4DD4365C89021183B760C76EFDE53E48676EB652E08E05A229A6A9AF1EF6B9A
      F67C59599953549487EED8411FFA5B5A066C23753AB040B25720B473FE81D203
      A49EFC21005F25A23F6493F3B70B57753611DD4F44F730F3145DD77C4290DE55
      BDB0D0048080E30B1BD1823172D7A433EC339FBD3D8E9B0B3E06D39350F80E40
      576B76BC3C10ADBAC988D77F87987FA734E33926AAEA50B6811E2148474ADD1F
      7DFCBDC31DEE57D735ECDBB72F980A77E69676EB6DEE5422FAA394F22B4AA950
      381C4CEFB61DC8B9019962DDA7049C39732600E413D1B7007C8D88222E6ACC63
      E59888DE27A23F6B9A782A10F0EDB36D8757AD6A1B13B03BF577DBC4080A6216
      ED1A56E82769EBC30FD7594B6E5F29B74E383580E4D6DA3B5BCA36D0CEAF1C30
      898D42D98B59E855CE178EEC8B2A2F9F8FB9734FC59225AB47D9B67C0AC06C17
      B65B6F72CD00EEF5FB8DDF4422A1B8526A2077DBB65102EAA95F3A947A209EFC
      480E9FEF06F065226A51F1B9AC317BCA119252D79FDBB673B965397F61564B66
      CC987198887A74D2CDCE765CED0838A3DFFC9EDA3AE199288065003E0720E20A
      E74F2A013749116A00AB0E76B066CD669F523C12C06897B65B6F721122FA866D
      3BF9D168FC3F57AD7AFBD095575E8CA79E7AB143BDA0EFFDADCD08DF154AC0D4
      4C7F9888EE46F2C99F9EA87063631E2F1707B016C063CCFC3211F60C1F3E44D8
      B6E357EA180FC2FC5B3D000C05D13F89F95C7738BFCF64A2DB003C0066E096C2
      36F7E1F319545555773533FF1EAD24DB2E6EB7DEE04C66BE5729F523226A1EE8
      884440ABB3DBFA2A93EE0CFB95523E21C49D00EEC871E707921344F390DC7576
      0780E5D5D5F5CB85106B354D1C6066F5D65BEFF4AC9E89A15BCE61A96BF70BE5
      CC21E5F8077C6210B41E8C64D0BD76CE0FC0304DCB61E636FB355CDE6EBDC1F9
      017C5508D120A5BC67C68C19D6902105476F5FF45D4C40ADF507A975C27E2BCC
      AC59B3100C06C9719C1B53013AF25CD048FDC569443494886633E36229D5B98E
      234749A9EC912347369696965A93264D84DF6F1C753FFA25D52FE1D9DF7D939E
      3A6946653C6FF854A5FBA70EF0AA4003C0DF85A6BF03E9A03CBABA8D1D689AB0
      6A6B9B0A00DC85E45E7C37B4477F710680994454E938CEC6C2C23C52AAFFE20D
      B4F27300A0960EA0954820807E88093863C60C082160DBF63C22FA35110D7751
      23F537E7473234D67C00570098278418E138D2528AAD60D02F354DB30D434B68
      9AE0575E79B54D3D4B23285E9C383E38FE837F3A7BA67DE20333347406B79A5D
      6FC9B37F9CDF04F85780FA2358C9F2873ED9C10E76ECD81F0F06FDE5006E43BB
      E3C25CD21E7DCD0588E8744DD3364522C14AA5FAEFA0D3567EAE01A0018B0998
      9AF41B0BE001223ACF858D34D09C24A21A00EB89B044297E09C9C8B676A6FDE8
      C4CA2E5FFE46FCDBF737CC01F8D7009DD99267FF387F23C0F782710F80C6F2BF
      5FD1A67C00EC8282707CC78EFD7E4DD3FE84A4A47BA0EB79C038006F1B867E5B
      5151DE47B6EDF4A9F8CE55310153EFFD7E21C4F788E8DA54FEAE6CA401E40492
      E7024E62E6F3015C8A64FCC2DA61C386ED1B3F7E1CFC7EA3C3AEC3572FFB26D7
      0E3D6D3F045682100268223107FAD8F92D265A0FF07701FE138068F9DFAFECD4
      0E2A2B6B9888CE22A27F47AB730FB3A03D7A9D23A2D14A3162B1C4D244C2B2DF
      7CF3AD96EFFB2B26607A04A0E148AFD0A762A0B2B23228A54044D710D11F89A8
      D0CD8DE4426E0380EB2B2A2AB69697CF0F656C8FBFD503442121ED799A635E0D
      F06CA519C394E6D7BA52EEA59C9A95E6C75138C5A4D528DDFF1E132D05F032A4
      DA0F21B8B3273F80447D7D934ABDEFFE9E886E72793DF717D7C0CCB74A291FF7
      F97C58BB766D7F29016D009C1602A5E70224FA5809981AFA9F00E011229A9525
      8DE436EEAF8180EFAE703860665A3ABCA30488C440078BE1FBE0ACCF45764DFF
      64F8F0A83941E9F307C06D977F85B444A8F180DFB09A34C7177162F9A34CA9F9
      3A649EE20286D52494E66F8E158C3A641B917A38761C42009F2DCA6807D1685C
      49C9701CE72A22FA0BD2A1CBDC5DCFFDC231F33A66BE0EC0CE3E5E15D0917CC0
      9B4889FED24F7D857E5002CE9E3D1B42904F4AF56500656EA8FC2CE53E6D59CE
      1EC3B07F3561C2C87875753D3FFFFC9296EFCBCBE7634BABF628AADA129FB9F6
      0BB5F5F979FCF0C6ED2DDCE7470081285033AA386006C38661C6ECE243350933
      08DCB7175D72C30ED598B120F8AFADB84C7620A55496E500C0C944F41FF09CBF
      0D47446500BEC8CCFF1108F8642261F5E52A9C8956C2BF7E53029E7FFE79D8B8
      713B264E1C793E801B01901B2A3F4BB900337FBDB13156BD71E3477F46B25707
      D0797B38BA3FB1FD84A91D3AF7DD1DDBCDAA1D7164F47714AE5B0F0BA5583534
      444144E301FC1780192EA83FB77144443711D1CBCCFC16FA7649B0FF95808B16
      2DC0C48923E9BDF776945A96F3170017BBA8F2B399AB03F07300FF0BA0C905BB
      CDDA70F1B8A9A4645896358D88EE0170315AD4D1AEA83FB771CF0602BE2F8742
      815AA5549F1FCE03F4534C4022124D4D317F7373FC3A005FE264286DB7557E36
      724124838B8E66E6AD7EBFAF56D3B400673AC310FDE7FC8D8D5165DB8E4F4A79
      2111FD1A498D83E7FC5D73631C477EF0EEBB1F560C1D5AC82B56ACECB5F6E88C
      9B38717CFF2801354DF81B1AA263A4543FE2640C3F37567EB6720680D389689E
      65D9424A75301C0ED69D76DAF484E338FCECB32FB5807DEDFC42086BD4A892F8
      CE9DFB3580A603F8766A7FC76417D79F9B3883998B8B8BF35EB46D277AF0E0C1
      E36A0F64D003B4560252BB3FEE1325A0A609EDF0E1865B01FC0CED4276BBA8F2
      73814B0058A3947A10C012223A00C0A9A8A8C0A2450B4084A3CA4E931C9152AA
      4BEE8A2B2E4620E0A38686663F11699665735D5D5388994F0170052523388D03
      B232D6DF40721680AF32F39F88087DF45A47E8AFD38185105A7D7D53A994F261
      20B9ECE7E2CACF15CE02B01DC0AB005632F30600872391A00C8783CAEF37ACC2
      C23C2B91B0F0C8234F63CE9C39D0340DB66D1B44A487C301DD3074F2FB0DB3B8
      38CF8CC74DF87C0558BD7A35F2F2F24808E1234240D3B42200A395529395E2E9
      00CE04301DC9597EEA85FB18ACDC5B4AA94F0A210E1515E5F5A912905AF5087A
      EA8F157A3126A061E8665555DD2D007E8376BA6F97567EAE7171008701EC24A2
      3D000E30F341004D4876F43A3347287966E248220A1221CE8C28333731B30580
      53CA443F92EABD22222A053006C050668E6070EDEAEB6BCE04F0958A8AF57F29
      2F3F2FB3D80BC7F4E46F1D13D0E9D398809A26ACEAEABA02009F86E7FC03C505
      297912F298561CE388E88B884843AB093AE623E9B5CE234BEE3717383F809BCE
      3A6BCE1221A84129EEADD7F1FE8D09B86DDBBE3833CA01CC7641A57ADC11AEF5
      884F87373BEF466E8E946AB1AE6B2651DFC504EC3325E09831C3E275754D7900
      AE47BBE1611654BEC779DC407301A5F8935555F58F0330D7AD5BD7F27D6F2A01
      45EA17D5FAC35EC824B169D30E46725268AE8B2AD5E33C2E9BB8B399794E6B3E
      2B9480F5F5CD4A4A6910D16F291917CE4D95EA711E97351C33FF9E99EF2422BB
      B7CF1C04FA2826606ABBEF24225AE4C64AF5388FCB168E881613D10900B6A20F
      6202EAED3F38DE4C0E1FAE87CFE78394F2022423FEB8AE523DCEE3B2881BC7CC
      8BDF7B6FC7D6F3CE9BD19B7A0000A0F6A7EBA6D7098F391321041CC729007009
      92812FDD58A91EE771D9C2694474E9ECD9D34610757DB2147A7646A00640E89D
      28017B2393D30194B9B8523DCEE3B2899BE538F2349F4F7FCD346D1BBDA80414
      ED3ED4701CCE5F565606292588A89C888A5C5EA91EE771D9C21529C5F36CDBB1
      9A9A62BD713AB086D4EA5FBA0368AD0434915C16EC7126448061E84389686116
      54AAC7795C3671F30E1F6E28B66DA7E5B3639CB0D7900A089AFEB05794808B17
      2F4055553D8844198093B2A4523DCEE3B2859B4E44A7A63F77A1129068DAB471
      81DADAA6F300146449A57A9CC7650B5708E05C21C46B679E390770A312301A4D
      0C61E6335D50591EE771B9C89D23A5CC9F31630AC16D4A404DD3B4DADAC69395
      524F0128754165799CC7E51A7710C045A5A5455B2DCBF1C34D4AC040C0884B29
      4FA1E4BE72375496C7795CAE7143893017A0ED7093129088EC83076B41C9F8E6
      1D3A159757AAC7795CB6703A80D9D168FCC14824D8649A768FE7ECFA4409F8CB
      5FDE19B36DA700A9C33E5C52591EE77139C731F3A94D4DB1406565CD314DD8A7
      93436F2A016FB9E53F0160029241205D53591EE771B9C601184BC94356AAD21F
      1C8F12506FF7615A09D8ED9880CC9C160D9D8AE452856B2ACBE33C2E07B90200
      A731F39A4B2EB904A619057AAE04049231018F5F095857D78444224144743252
      3D8B8B2ACBE33C2ED7381DC0298661D0E1C3D5C0402B0189088140201FC970D0
      6EAB2C8FF3B85CE44EB26D3B7FCE9C930037280101140198E4D2CAF2388FCB35
      6E12110DD9BE7DAF89815602A6AE89E4EDFEF3388FEB2FAE50089A8663DBBADF
      6684AF77E2CC3DD800743E3EFEF8000A0A22D300445C5A591EE771B9C645004C
      F1FB8DA58E231D0C94129008347EFC88605D5DD314009A4B2BCBE33C2ED7388D
      1963E371D36E6A8AF1EAD56B5ABEEF57252033FB1309B300C004175796C7795C
      2E72E3ABABEB4344144D7F36204A40DB967E661E870C974B2ACBE33C2ED7B813
      88289CFE6C4094809AA699B6EDE4C1DBFDE7711ED7DFDC30222A015035603101
      B76DDB934032F4774B4FE4D2CAF2388FCB352E8423D2FB81890958549407661E
      9F2A8C9B2BCBE33C2ED7B810338F6D6E8E0303A1046C6E8EAB540147A5BE7773
      65799CC7E51AA711D1E8C99347F774F76EEF280153D149F5D47B88DB2BCBE33C
      2E17B911D16822ACEB5A82990744096820B503300B2ACBE33C2ED7B802DB7610
      8904E3E86F2560AA703A1185B2A4B23CCEE3728DD34DD3B2F6EE3DC4EBD655B4
      7CDF2F4A4022021108202D4B2ACBE33C2ED73852AA2DDC6F4AC0D2D262DAB5AB
      32609A36654965799CC7E51CC7CC2D9FF7AB12B0AAAA2E6818BA047060A02BC1
      E33C6E90720790F4D1FE570232B31189049B9B9A624B005C0720E8F2CAF2388F
      CB252EC6CCAF12912C2CCC03064209585A5A6411D14B005E707965799CC7E514
      C7CCCF33F32B44042168609480BB761D6429653D337F1FC04AB75696C7795C8E
      71AF03F8BEA6698D45457903171370F9F2D721848052EA0366FE22333F954AC3
      4D95E5711E972B9CC9CC4F00F8A2CFE7DB7A0CCEDF4109981E01A47B045EB66C
      458F8E06AFA8A84061611E2A2A2AB6F87CC61D44F443001FF29170E16EAF548F
      F338B7730AC01666FEB652EA3621685B241210CCDC53E777D04E0948ED96057A
      E4FCED392148578A9DBABAA6B1CC7C1D117D12C08938128BDC4D95EA711EE776
      CE64E6AD009E24A2477D3EDF76227028E43FD6A3C11348BDDEF7FAE9C068B751
      C8B26C81E446A1F944B418C059443412A9D5822CA87C8FF3B881E0E2CCBC1FC0
      DBCCFC0A33BF8EE4729F1A32A400380EBF442713831D3A80E375FED6DC19679C
      81E49B0005893051299EC1CC2733F349004E46329088B795D8E3063317037088
      085B01DA4C84754AF11AC7710E040201B3BEBE1EDBB66DEB55BF6CC5F5CEE9C0
      99B8FCFC209821888884A03DBAAE7D148D9A0F35354543008603380DC04C00A7
      039846C99D856124E30DBAA9913CCEE37A8393009A011C06F001808D0036689A
      D8E6F71B358180AFFE820BE6C4D7ADDB86471E79A6E56F7BD3F9DB2B01DBEF05
      E8B612B03B85613E221A92926D2995ADEB822B2A2AA20076CC9A357B8710E229
      661921A2D100A628C52730F3240053004C44F2D091702A2F3735A6C7795C579C
      8DE4D3BD86997702D8C6CC5B89680B80EDCC5C130E07620505119F6D3B3E6676
      004A2C59B20E4B96BCDA924E6F3FF9D3C54BB1E895D3818F952B2ECE4B57A543
      44FB344DEC9C3469B4F9C61B1B34228A08210A018C4F75089384109353BF0F47
      F21C82502A7DB734BAC70D3ECE42D2D19B00EC07B08B88F602D84D44DB98D576
      66AE13424401C88A8A0A5C70C1F92022721C194C24AC56FBF4F9984EE61AD0D3
      818F87534AB5E29223840F3ED8850D1B3648000D001AAEBFFEF2DDB3669DF8FA
      2BAFAC0D241276816DDB8669DA010063008C07308E88C6A67E1F4344C5484E34
      0698B9C36E47971A91C7B99B73882881E4045D0D803D00F632F31E22DA0D6017
      80BD44D4180CFA5430E8B703019F1908F82DC791F8E73F8F0865CBCBE7434AD5
      DBEFF2C77C3A70DA415A2B015BC4407D55989E70D5D50DE2A597D60400187EBF
      D15850104E388EE4975E5AF6D19C3973A0EB3A1289842184086B9A1802A05429
      354C4A350CC0A8D4ABC57824839716020811512095BF1B8DCDE306865348DA60
      0C401D80DDA99FFD44542D045512D16EDB76F6038812513C3F3FDF8EC7E3183E
      BC08C1A09FEAEA9A024AB1A114CB58CC746231137DED1F3DE4FCA97F6DA49480
      545E3E9F907CF223F561B795806EB8B90B2F5C082222295500802E04D93E9F91
      8846E3A8AAAA85AEEB06118598394244A352AF1163010C67E611004623392199
      87D4C801C9786B6E304A8FEB5DCE41D2861244D40CE010803DCCBC8799F70248
      3FD10F3273B3A689C4B06145E9D1B1A3EBBAC9ACF0ECB3AFB424E876FF68C7E9
      483EE04DA0174F071E48CE71641B4E29588E23B17CF9EB69CCBEE69A4F34E4E5
      851A0F1EACAD61E60F7C3EDDAAAE6E70E2F1841F409088C244340CC04800A389
      680C929DC250662E61E6124A9EC7E64FFDF8E075126EE3241159481A7882999B
      005421E9E40799F92011550238A469A246D3441D400D8EE3D431234E445C5191
      8CAA73E1850BA169822CCB099AA69DB63FDB346DB73DD18F856BA304D453BF74
      36E43F6A26D9C2D5D53589BABAA616CEB61D2714F2ABB7DE7A3B0E200EA0F69A
      6B3EB1D7E7332A9A9B633ECBB27DB19849B198C9524A1F3307344D2B025002A0
      8499870941238830841905CC5C00A038F51341B2833000184464A4EA995CE834
      6EE618C9776F1B29092B335B484EB6D501A84DFD1C065047444D44A805A89259
      ED574AD51351828812CC6C4E9D3A59329B686C8CF91D47FA886007837ED3B61D
      7EFEF925008ED88BE348E138D2B5F67C9C5C9B117E262150FABBD61AE2AE6615
      738E13422498592D5DFA5A4BDDDC7CF335282C8C60CF9E438669DA86699A686A
      8A2BC7910633FB88C820A21092730DC544348C08854A7108C9158BFCD44F5EEA
      2702208F88D2AF1F3A336B3832219BFE574372C4D1D25E2E73D6F61C33B344F2
      95D249FDDBF27F227290EC789B524FEA363FCCDC4044CD4488138926806B98B9
      8A1975CC1C47F2296F01B0F2F343767171816E9A964144D2EF374C29159E7EFA
      A59672A5DAD81576E5162E7D659A254FCF160AB47B67182C9C52AAC3EBD0FEFD
      D5B47F7F757A3FB51442330B0A22BC74E96B893477EDB597C1E733D0D8183594
      529A61E8B2A4A4C0FEF8E34A1C38500DBFDFAF33B34E44BA10C2A7EB5A88887C
      522A21A5D4913CF0219C9AB70821D93184D39D04331B488E3002A91F7FBB7FD3
      FF3798D997E2752403B8A6277B058E88AD38BDE1848818804A4D8839483E811D
      1C19569BA93A4CA4FE6DF9493DA94D0051A55414408C88E2484EAAC5919A3823
      225BD384C98C849432C6CC36333B44E430B36D9A96DCBCF97D7CEA535768B158
      C210826430E8B71D47E289279E6F698F0B2E580821881C47FA1A1BA33A5213D8
      8984D5D930DD3576E516AE2B2560EB75423BF5C31ED791E3568FC334575BDBD8
      7A4955251296D3D41403006CDEBC19009C4B2E59EC681AC1B61D9D195121481A
      86E128A5F0DC7347269800E0FAEBAF001109C791221289A8BFFEF51F6AFEFCF9
      D8BF7F3FC2E1B040726420344DD3344DF88520432986E348C9CC8299D3A20F4A
      FF689A308848538AA552CA616626A2969E20F93BA0699A26840000C771A40940
      A63A0795FE3F11A9C2C2880806FD545C5CE83CF1C4E32A16E336A386DB6FBF01
      73E79E82279E58A15996A311411986EE28D576426DD1A20520225AB468414BFD
      0170A2D196FEB5A59EA5942465F2D56AA0ED208BB94E4700E92DC2E9A15B673D
      8CC71D23575E3E1FA669014903A714232DCBE9ECC985EAEA7A2D9526D7D63672
      79F9FCD69CBAE28A8B553018407D7DA360664B08C1BAAE49666ED399DC7DF71D
      F8E10FEFC575D75D2EE271531886AE8A8AF29469DAF8FBDF9F6CE1FEEDDFBE88
      6F7CE333F8CA57FE4B98A625884805837E25A5C4934F1E59CFBEFCF20B1108F8
      515FDFA429C5B02C47555656F339E7CC6FE3FCE5E5F3B17DFB3E6CDFBE2F7D1F
      0A80EC6C428D99C1CCAE6CB71CE38E2801D395DFEA0BA4FEB0C37E7E8F731FD7
      DC1C4373732CFD74578054966577E0DE7AEB3D2C5AB4A0858BC74DD5D818EDC0
      BDFBEE36DC70C3DDADD2838AC7CD0E5C349A40349AE850BED65304D9507F8394
      4B5FFCFF01B3461C2F1CE9E8800000000049454E44AE426082}
    Icons = dmHelpDesk.imgList
    OnClick = TrayIcon1Click
    Left = 547
    Top = 232
  end
  object imgList: TImageList
    Height = 32
    Width = 32
    Left = 474
    Top = 232
    Bitmap = {
      494C010114007800040020002000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      000000000000360000002800000080000000C000000001002000000000000080
      0100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF00FDFDFDFFFCFCFCFFFDFDFDFF0000
      0000FEFEFEFFF8F8F8FFEDEDEDFFDDDDDDFFC9C9C9FFB5B5B5FFA3A3A3FF9494
      94FF888888FF7F7F7FFF777777FF727272FF727272FF777777FF7F7F7FFF8888
      88FF949494FFA3A3A3FFB6B6B6FFC9C9C9FFDDDDDDFFEDEDEDFFF8F8F8FFFEFE
      FEFF00000000FDFDFDFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000C0CD0000D0DCC000C0CCA000D0D
      C9000D0DC9000D0DC9000D0DC9000D0DC9000D0DC9000D0DC9000D0DC9000D0D
      C9000D0DC9000C0CCA000C0CCC000B0BD2000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FF0080000000800000008000
      000080000000FFFFFF000000000000000000FFFFFF008000000000000000FFFF
      FF00800000008000000080000000800000008000000080000000800000008000
      0000800000008000000080000000800000008000000080000000800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFEBEBEBFFBCBC
      BCFF929292FF737373FF5B5B5BFF4B4B4BFF3F3F3FFF373737FF343434FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF343434FF373737FF3F3F3FFF4B4B4BFF5B5B5BFF737373FF9292
      92FFBCBCBCFFEBEBEBFFFCFCFCFFFCFCFCFF0000000000000000000000000C0C
      D0000D0DC9000D0DC9000C0CCC000303F0000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000303F0000C0CCA000D0DC9000D0D
      C9000C0CD0000000000000000000000000000000000000000000000000000000
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A00BDA59C000094000000940000009400000094000000940000B5A5
      9C00000000000000000000000000000000000000FF00FF000000800000008000
      000080000000FFFFFF000000000000000000FFFFFF008000000000000000FFFF
      FF00800000008000000080000000800000008000000080000000800000008000
      0000800000008000000080000000800000008000000080000000800000008000
      00008000000080000000800000000000FF00FDFDFDFFF0F0F0FF717171FF3535
      35FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF353535FF727272FFF0F0F0FFFDFDFDFF00000000000000000D0DC9000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000D0DC90000000000000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7EFDE000094000031CE5A0031CE5A0018B5310000940000B5A5
      9C00000000000000000000000000000000000000FF00FF000000FF0000008000
      000080000000FFFFFF0000000000FFFFFF0000000000FFFFFF0000000000FFFF
      FF00800000008000000080000000800000008000000080000000800000008000
      0000000000000000000000000000000000000000000000000000800000008000
      00008000000080000000800000000000FF00FEFEFEFFEBEBEBFF545454FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF545454FFEBEBEBFFFEFEFEFF00000000000000000C0CCC000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000C0CCC0000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7EF000094000052EF94004AEF8C0029C6520000940000B5A5
      9C00000000000000000000000000000000000000FF00FF000000FF000000FF00
      000080000000FFFFFF0000000000FFFFFF0000000000FFFFFF0000000000FFFF
      FF00800000008000000080000000800000008000000000000000000000000000
      0000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000000000000000
      00008000000080000000800000000000FF00FDFDFDFFF6F6F6FF6C6C6CFF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF6C6C6CFFF6F6F6FFFDFDFDFF00000000000000000D0DC9000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000D0DC90000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFFFF700FFFF
      F700FFFFF700FFFFF7000094000052EF8C004AE7840029C64A0000940000BDA5
      9C00000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF000000FFFFFF000000000080000000FFFFFF000000000000000000FFFF
      FF008000000080000000800000000000000000000000C0C0C000C0C0C000C0C0
      C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0
      C0000000000080000000800000000000FF00FCFCFCFFFDFDFDFF939393FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF939393FFFDFDFDFFFCFCFCFF00000000000000000D0DCC000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000D0DCC0000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6B500DEC6B500DEC6
      B500DEC6B500DEC6B500DEC6B500DEC6B500DEC6B500EFDED600009400000094
      000000940000009400000094000052EF8C004AE7840029C64200009400000094
      0000009400000094000000940000000000000000FF00FF000000FF000000FF00
      0000FF000000FFFFFF000000000000000000000000000000000000000000FFFF
      FF00800000000000000000000000C0C0C000FFFFFF00C0C0C000FFFFFF00C0C0
      C000FFFFFF00C0C0C000FFFFFF00C0C0C000C0C0C000C0C0C000C0C0C000C0C0
      C0000000000080000000800000000000FF00FCFCFCFFFEFEFEFFC9C9C9FF3D3D
      3DFF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF3D3D3DFFC9C9C9FFFEFEFEFFFCFCFCFF00000000000000000B0BD2000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000B0BD20000000000000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6B500DEC6B500DEC6
      B500DEC6B500DEBDB500DEBDB500DEBDAD00DEBDAD00EFDED6000094000042DE
      6B0039D65A0031D65A0039D6630052EF84004AE7840039DE6B0021C6420029C6
      4A0029C64A0018B5310000940000000000000000FF00FF000000FF000000FF00
      0000FF000000FFFFFF000000000080000000FFFFFF000000000000000000FFFF
      FF0000000000FFFFFF00C0C0C000FFFFFF00C0C0C000C0C0C000C0C0C000C0C0
      C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C00000000000000000000000
      00000000000080000000800000000000FF00FCFCFCFFFCFCFCFFF3F3F3FF6E6E
      6EFF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF363636FF6A6A6BFF9D9EA0FFA3A4A6FF9FA0A3FF7D7E7FFF4040
      40FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF6F6F6FFFF4F4F4FFFCFCFCFFFCFCFCFF0000000000000000000000000606
      E8000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000505E7000B0CCA000B0CCA000B0CCA000606E2000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000606E8000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00DEC6BD00DEC6BD00DEC6BD00DEC6
      B500DEC6B500DEC6B500DEBDB500DEBDB500DEBDAD00EFDED6000094000063FF
      A5005AF7940052EF8C0052EF8C004AEF84004AE784004AE784004AE784004AE7
      84004AE78C0031CE5A0000940000000000000000FF00FF000000FF000000FF00
      0000FF000000FFFFFF0000000000FFFFFF000000000000000000800000000000
      0000FFFFFF00C0C0C000FFFFFF00C0C0C000FFFFFF00C0C0C000FFFFFF00C0C0
      C000FFFFFF00C0C0C00000000000000000000000000080808000C0C0C000C0C0
      C0000000000080000000800000000000FF00FCFCFCFFFCFCFCFFFEFEFEFFC7C7
      C7FF434343FF333333FF333333FF333333FF333333FF333333FF333333FF3434
      34FF474849FF8D8E91FFEDE2CDFFF8D389FFF8CF7EFFF8D080FFF7E3BAFFA3A3
      A3FF363636FF333333FF333333FF333333FF333333FF333333FF333333FF4343
      43FFC7C7C7FFFEFEFEFFFCFCFCFFFCFCFCFF0000000000000000000000000B0B
      D2000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000303F0000B0CCA000000000000000000F2A1010000000000000000000707
      E2000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000B0BD2000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6BD00DEC6BD00DEC6
      BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDB500EFDED600009400006BFF
      AD0063FF9C005AF79C0052F78C0052EF84004AEF840052EF840052EF8C0052EF
      8C0052EF940031CE5A0000940000000000000000FF00FF000000FF000000FF00
      0000FF000000FF000000FFFFFF0000000000000000008000000000000000FFFF
      FF00C0C0C000FFFFFF00C0C0C000C0C0C000C0C0C000FFFFFF00C0C0C000C0C0
      C0000000000000000000808080008080800080808000C0C0C00080808000C0C0
      C0000000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFBFB
      FBFFACACACFF444444FF333333FF333333FF333333FF333333FF4B4B4BFF9D9E
      9FFFDCD6C9FFF5E0B6FFF3BB4AFFEE9F01FFEE9F01FFEE9F01FFF2B130FFE0D9
      CBFF4A4B4CFF333333FF333333FF333333FF333333FF333333FF444444FFABAB
      ABFFFBFBFBFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      00000909DF000000FF000000FF000000FF000000FF000000FF000303F0000C0C
      CA000000000000000000EFA00100EE9F0100EE9F0100EE9F0100F0A001000000
      00000303F0000000FF000000FF000000FF000000FF000000FF000000FF000808
      DE00000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6BD00DEC6BD00DEC6
      BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500EFDED600009400000094
      00000094000000940000009400005AF7940052EF8C0039D65A00009400000094
      0000009400000094000000940000000000000000FF00FF000000FF000000FF00
      0000FF000000FF000000FF000000FFFFFF00FF00000000000000FFFFFF00C0C0
      C000FFFFFF00C0C0C000FFFFFF00C0C0C000FFFFFF00C0C0C000FFFFFF000000
      00000000000080808000C0C0C00080808000C0C0C00080808000C0C0C0000000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFBFBFBFFCFCFCFFF7F7F7FFF454545FF333333FF5D5E5EFFD0CDC8FFF8D9
      9BFFF4BB47FFF4BC4CFFF0AD26FFEE9F01FFEE9F01FFEE9F01FFF1AD23FFE6DD
      CBFF505052FF333333FF333333FF333333FF444444FF7F7F7FFFCFCFCFFFFBFB
      FBFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000A0AD6000D0DC9000303F0000000FF000404ED00000000000000
      0000F0A00100F0A00100EEA00100EE9F0100EEA00100EEA00100EFA001000000
      00000303EE000000FF000000FF000000FF000000FF000606E6000A0AD6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500EFDEDE00EFDED600EFDE
      D600EFDECE00EFDECE000094000063FF9C005AF78C0029CE4A0000940000BDA5
      9C00000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF000000FF000000FF000000FF00000000000000FFFFFF00C0C0C000FFFF
      FF00C0C0C000FFFFFF00C0C0C000FFFFFF00C0C0C00000000000000000008080
      800000000000C0C0C00080808000C0C0C00080808000C0C0C000C0C0C0000000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFEFEFEFFF9F9F9FFD4D4D4FF9C9C9DFFD6D3CCFFF7CB72FFF3BB
      49FFF3DDB2FFDFDCD6FFF6E0B5FFF4BB47FFF3B73DFFF4B73DFFFAD58BFFBFBE
      BBFF3B3B3BFF333333FF4F4F4FFF919191FFD5D5D5FFF9F9F9FFFEFEFEFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000D0DCC0000000000F1A10100EFA0
      0100000000000000000000000000F1A10100F0A00100F1A10100000000000E0D
      CF000000FF000000FF000404ED000C0CCA000909D80000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DECEC600DECEC600DECEC600DECE
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDECE000094000063FF9C005AF7940031CE520000940000BDA5
      9C00000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF000000FF000000FF00000000000000FFFFFF00C0C0C000FFFFFF00C0C0
      C000FFFFFF00C0C0C000FFFFFF00C0C0C0000000000080808000808080008080
      80000000000080808000C0C0C00080808000C0C0C000C0C0C000000000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFEFEFEFFFEFEFDFFF6D084FFF3BC4EFFECE4
      D3FF88898CFF4C4C4DFF969797FFCDCAC5FFD3D0C8FFD2CFC8FFB3B2B2FF5757
      57FF525252FF9F9F9FFFE2E2E2FFFCFCFCFFFEFEFEFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000EE9F01000000
      000020226F000C0CCC000D0DC900100ED100120FD200110FD1000D0DCC001D1D
      89000C0CCC000D0DC90000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDECE00009400006BFFAD0063FFA50039D65A0000940000BDA5
      9C00000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF000000FF000000FF00000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00C0C0C000FFFFFF00C0C0C00000000000808080008080800080808000C0C0
      C00000000000C0C0C00080808000C0C0C00080808000C0C0C000000000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFEFEFEFFF9E9CAFFF1B43AFFFBECCFFFEEEF
      F1FF6F6F6FFF333333FF343434FF3D3D3DFF404040FF3F3F3FFF343434FF6D6D
      6DFFE3E3E3FFFDFDFDFFFDFDFDFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      00000000000000000000000000000000000000000000EEA00100000000000000
      00000D0DC9000000FF000000FF000000FF000000FF000000FF000000FF000D0D
      C900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDB500DEBD
      AD00DEBDAD00EFDECE000094000000940000009400000094000000940000BDA5
      9C00000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF000000FF00000000000000C0C0C000FFFFFF00C0C0C000FFFFFF00C0C0
      C000FFFFFF00C0C0C00000000000FFFFFF008080800080808000C0C0C0008080
      80000000000080808000C0C0C00080808000C0C0C00000000000800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFBFCFCFFFCFCFCFFF4C973FFF5CC7AFF00000000DDDD
      DDFF535353FF333333FF333333FF333333FF333333FF333333FF333333FF5353
      53FFDEDEDEFFFDFDFDFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      000000000000000000000000000000000000EC9E0200EC9E0200000000000000
      00000404ED000000FF000000FF000000FF000000FF000000FF000000FF000404
      ED00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDED600EFDECE00EFDED600FFFFF700FFFFF700FFF7EF00BDA5
      9C00000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF000000FF00000000000000FFFFFF00FFFFFF00FFFFFF00C0C0C000FFFF
      FF00C0C0C00000000000FFFFFF0000000000FFFFFF008080800080808000C0C0
      C00000000000C0C0C00080808000C0C0C0000000000080000000800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFDFFFBF4E8FFF1B844FFF9E8C4FF000000009595
      95FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF959595FFFEFEFEFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      000000000000000000000000000000000000EEA0010000000000000000000D0D
      C9000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000D0DC9000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      BD00DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFF7EF00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF00000000000000FFFFFF00C0C0C000FFFFFF00C0C0C000FFFFFF00C0C0
      C0000000000080808000C0C0C000FFFFFF0000000000FFFFFF00C0C0C0008080
      80000000000080808000C0C0C000808080000000000080000000800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFEFEFFFFF9E8C7FFF1B845FFFCF7EBFFE3E4E4FF5757
      57FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF575757FFE4E4E4FFFDFDFDFFFBFCFCFFFBFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      000000000000000000000000000000000000EC9E020000000000000000000404
      ED000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000404ED000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7EF00FFF7EF00FFFFEF00F7E7D600845A
      4A00000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF00000000000000FFFFFF00FFFFFF00C0C0C000FFFFFF00FFFFFF000000
      000080808000808080008080800080808000FFFFFF0000000000FFFFFF00C0C0
      C00000000000C0C0C000C0C0C000000000008000000080000000800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFBFCFCFF00000000F8DFACFFF3BF56FFF8F6F3FF858585FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF848484FFF7F8F8FFFDFDFDFFFDFDFDFFFDFDFDFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      000000000000000000000000000000000000EEA00100000000000707E2000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000707E20000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00F7E7DE008463
      4A00000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF00000000000000FFFFFF00C0C0C000FFFFFF00C0C0C000FFFFFF000000
      00008080800080808000C0C0C00080808000C0C0C000FFFFFF0000000000FFFF
      FF0000000000C0C0C00000000000800000008000000080000000800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFBFCFCFFFCFCFDFFF9EACCFFF2BA49FFF5C562FFD0D0D0FF424242FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF424242FFD0CFCDFFF9D99AFFF4CA75FFFAEFD9FFFDFDFDFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000EFA00100EFA001000909D8000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000B0BD60000000000EC9E020000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00E7CECE00E7D6CE00E7CECE00DECE
      CE00DECECE00DECECE00DECEC600DECEC600DEC6BD00DEC6BD00DEC6BD00DEC6
      B500DEC6B500CCAE9F00D3B4A400E7C6B500FFF7EF00FFF7F700F7E7DE008463
      5200000000000000000000000000000000000000FF00FF000000FF000000FF00
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000008080
      8000808080008080800080808000C0C0C00080808000C0C0C000FFFFFF000000
      0000000000000000000080000000800000008000000080000000800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFBFBFCFFFBFAF8FFF2BE55FFEE9F01FFF6C563FFA2A2A2FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FFA29F9AFFF4BA46FFEE9F01FFF4CA75FFFDFDFDFFFBFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      00000000000000000000EEA00100EC9E0200F1A101000D0DC9000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF00100FC800F1A10100EE9F0100EC9E0200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00006E50430000000000FFFFFF00CFCFCF0000000000756D6D00DECECE003B36
      340057504D00DEC6C600DEC6C60037312F00534A4700DEC6B500DEBDB500A68D
      8100181412000000000000000000342C2800E7DFD800FFF7F700F7E7D6008463
      4A00000000000000000000000000000000000000FF00FF000000FF000000FF00
      000000000000FFFFFF00FFFFFF00C0C0C000FFFFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF0080000000FFFFFF008000000080000000800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFBF9F5FFF1B845FFEE9F01FFF5C563FF959595FF333333FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF333333FF95928DFFF4BA45FFEE9F01FFF4C465FFFCFCFCFFFBFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      00000000000000000000EC9E0200F0A00100F1A101000D0DC9000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF00100FC800F1A10100EE9F0100EC9E0200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007450430000000000FFFFFF007C7C7C000000000022202000DECECE003733
      3100534D4A00DEC6C600DEC6C60037312F00534A4700DEC6B500D7B7AF001B17
      15003E353000D0B19A00BEA28D001F1A180050504D00FFFFF700F7E7DE008463
      5200000000000000000000000000000000000000FF00FF000000FF000000FF00
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000808080008080
      800080808000C0C0C00080808000C0C0C00080808000C0C0C000C0C0C0000000
      0000FFFFFF0000000000FFFFFF0000000000FFFFFF0080000000800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFBF9F5FFF1B846FFEE9F01FFF5C562FFC1C1C1FF3F3F3FFF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF3F3F3FFFC2BFBAFFF4BA45FFEE9F01FFF4C466FFFCFCFCFFFBFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      00000000000000000000EEA00100EC9E0200F0A001000C0CD0000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF00100ECE00F0A00100EE9F0100EC9E0200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007456430000000000FFFFFF00242424006868680004040400CFCFCF004040
      400060606000FFFFFF00FFFFFF004040400060606000FFFFFF00D7D7D7000000
      0000B3B3B300FFFFF700FFFFF7009797920000000000F7F7EF00EFD6CE008C63
      5200000000000000000000000000000000000000FF00FF000000FF000000FF00
      000000000000FFFFFF00FFFFFF00C0C0C0000000000080808000C0C0C0008080
      8000C0C0C00080808000C0C0C00080808000C0C0C0008080800000000000FF00
      0000FF000000FFFFFF000000000000000000FFFFFF0080000000800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFBF9F5FFF1B846FFEE9F01FFF4C361FFECECEBFF555555FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF575757FFECEAE4FFF3B843FFEE9F01FFF4C466FFFCFCFCFFFBFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      00000000000000000000EC9E0200EE9F0100EE9F0100000000000404ED000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000404ED0000000000EFA00100EE9F0100ED9E0100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007450430000000000CBCBCB0000000000DFDFDF004C4C4C00707070004040
      400060606000FFFFFF00FFFFFF004040400060606000FFFFFF00CBCBCB000000
      0000A69A9400E7D6CE00DECEC600857B750000000000A8928A0094736300AD8C
      8400000000000000000000000000000000000000FF00FF000000FF000000FF00
      000000000000FFFFFF00FFFFFF00FFFFFF00000000008080800080808000C0C0
      C00080808000C0C0C00080808000C0C0C0008080800000000000FF000000FF00
      0000FFFFFF00000000000000000000000000FFFFFF0080000000800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFBF9F6FFF2B948FFEE9F01FFF4C361FFECECECFF575757FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF585858FFEDEAE5FFF3B843FFEE9F01FFF4C568FFFCFCFDFFFBFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      00000000000000000000ED9E0100EE9F0100EE9F0100000000000C0CCC000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000C0CCC0000000000EFA00100EE9F0100ED9E0100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007456430000000000707070003C3C3C00FFFFFF00AFAFAF001C1C1C003C3C
      3C0060606000FFFFFF00FFFFFF004040400060606000FFFFFF00F3F3F3000202
      010064504500A58C7B00A5846B005741340002020100946B5200A5847B000000
      0000000000000000000000000000000000000000FF00FF000000FF000000FF00
      000000000000FFFFFF00FFFFFF00C0C0C0000000000080808000C0C0C0008080
      8000C0C0C00080808000C0C0C0000000000000000000FF000000FF000000FF00
      0000FF000000FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFBFCFCFFFBFBFCFFF6D594FFEFA615FFF4C25FFFEFEFEFFF5B5B5BFF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF5B5B5BFFEFECE6FFF3B842FFF0AB20FFF7DFADFFFDFDFEFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000EEA00100EE9F0100000000000C0CCC000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000C0CCC0000000000EFA00100EE9F010000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000074564300000000001C1C1C0097979700FFFFFF00FBFBFB00181818000808
      080060606000C3C3C3009F9F9F00282828003C3C3C009F9F9F00CFCFCF004D44
      410012100E00938E850093856C000C0A07004A3A2800A58C7B00000000000000
      0000000000000000000000000000000000000000FF00FF000000FF000000FF00
      000000000000FFFFFF00FFFFFF000000000080808000C0C0C00080808000C0C0
      C00080808000C0C0C00000000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FFFFFF00FFFFFF00800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFBFBFCFFFCFCFBFFF7DCA6FFF3BC4EFFF7F4EFFF6F6F70FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FF6F6F71FFF6EFE0FFF2B740FFF8E6C0FFFCFCFCFFFBFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      000000000000000000000000000000000000EEA00100000000000D0DC9000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000D0DC90000000000EEA001000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000088644E004848480054545400F7F7F700FFFFFF00FFFFFF00979797004040
      40009B9B9B008B8B8B0040404000404040004040400040404000A3A3A300CABA
      B20064574A00453E350041362700624D350094756D0000000000000000000000
      0000000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF00000000000000FFFFFF00000000008080800080808000808080008080
      80000000000000000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000800000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFDFDFEFFFBF2E0FFF1B640FFFCECCCFFA6A6A8FF3333
      33FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF333333FFA6A7A9FFFAE1B0FFF2BB4DFFFBF8F1FFFCFCFDFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      000000000000000000000000000000000000ED9E0100000000000C0CCC000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000C0CCC0000000000ED9E01000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF00000000000000FFFFFF00000000008080800080808000000000000000
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF0000008000
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFBFCFCFFFCFCFCFFF5CD7DFFF4C463FFE8E6E1FF6566
      66FF333333FF333333FF333333FF333333FF333333FF333333FF333333FF3333
      33FF656667FFE8E3D7FFF3BC4CFFF7D89CFFFEFEFFFFFBFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      000000000000000000000000000000000000EC9E0200EEA00100000000000505
      E7000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000505E70000000000EFA00100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF000000FF00000000000000000000000000000000000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      00008000000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFDFDFDFFFBF3E3FFF2BA4AFFF7CF80FFD9D7
      D2FF707173FF3A3A3AFF333333FF333333FF333333FF333333FF3A3A3AFF7071
      73FFDAD4CAFFF5C667FFF3C260FFFBF8F0FFFCFCFDFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      00000000000000000000000000000000000000000000ED9E0100000000000000
      00000506E5000000FF000000FF000000FF000000FF000000FF000000FF000506
      E50000000000EFA00100ED9E0100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF00000080000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFEFEFEFFFAEED5FFF2BB4CFFF4C3
      5FFFEFDEBDFFC3C1BEFF97989BFF848588FF848588FF98999BFFC3C0BAFFEEDA
      B0FFF4BD50FFF3C25FFFFBF3E4FFFDFDFDFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000ED9E0100EFA0
      0100000000000E0DCF000B0CCA000C0CCA000C0CCA000C0CCA00100ECE000000
      0000EFA00100ED9E010000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FF00FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000800000000000FF00FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFBFCFCFFFEFEFEFFFBF4E6FFF5CF
      81FFF2B740FFF5C158FFF7D082FFF7D797FFF7D695FFF7CF7DFFF5BF52FFF2B8
      43FFF6D594FFFCF8EFFFFDFDFDFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EE9F0100F1A10100000000000000000000000000F0A00100F1A10100EE9F
      0100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF00FDFDFDFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFDFDFDFFFDFD
      FCFFFBF0DBFFF7D89AFFF4C668FFF3BD52FFF3BE54FFF5C86EFFF8DCA4FFFBF3
      E3FFFEFEFEFFFDFDFDFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFDFDFDFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EE9F0100EE9F0100EE9F0100EE9F0100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000101010001010
      1000101010000042000000420000004200000042000000420000004200000042
      0000004200000042000000420000004200000042000000420000004200000042
      0000004200000042000000420000004200000042000000420000004200000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A00BDA59C000094000000940000009400000094000000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000000000
      00007B7BCE001010AD001010AD005A5AC6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009494DE009494D600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000010101000FFFFFF005252
      5200525252001010100000840000008400000084000000840000008400000084
      0000008400000084000000840000008400000084000000840000008400000084
      0000008400000084000000840000008400000084000000840000008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      BD000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7EFDE000094000031CE5A0031CE5A0018B5310000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000008484
      DE000010BD001042EF001039D6000821BD000000AD005A5ACE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008484DE000008AD000010AD001010A5008C8CD60000000000000000000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      1000101010006BCE84006BCE840063CE7B005ACE7B0052C6730052C66B004AC6
      6B004AC66B0042C6630042C6630039C65A0031BD5A0029BD520029BD520021BD
      4A0021BD4A0021BD4A0018BD420018BD420018BD420018BD4200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      BD000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7EF000094000052EF94004AEF8C0029C6520000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000000808
      B500184AFF00184AFF001842F7001042EF001039D6000818B5001818B5000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      D6000008B5000839F7000839E7000029C6000010AD000000A5004242B5000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      1000101010006BCE84006BCE840063CE7B005ACE7B0052C6730052C66B004AC6
      6B004AC66B0042C6630042C6630039C65A0031BD5A0029BD520029BD520021BD
      4A0021BD4A0021BD4A0018BD420018BD420018BD420018BD4200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000BD000000BD000000
      BD000000BD000000000000000000000000000000000000000000000000000000
      000000000000000000000000BD000000BD000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFFFF700FFFF
      F700FFFFF700FFFFF7000094000052EF8C004AE7840029C64A0000940000BDA5
      9C000000000000000000000000000000000000000000000000009494DE000821
      CE001852FF00184AFF00184AFF00184AFF001842F7001042E7000829BD000000
      AD009494E70000000000000000000000000000000000000000007373D6000008
      B5000842F7000839F7000839EF000839EF000831E7000831D6000010A5004A4A
      B500000000000000000000000000000000000000000010101000FFFFFF005252
      520052525200101010006BCE84006BCE840063CE7B005ACE7B0052C6730052C6
      6B0052C66B004AC66B0042C6630042C6630039C65A0031BD5A0029BD520029BD
      520029BD520021BD4A0021BD4A0018BD420018BD420018BD4200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000BD000000BD000000
      BD000000BD000000000000000000000000000000000000000000000000000000
      000000000000000000000000BD000000BD000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6B500DEC6B500DEC6
      B500DEC6B500DEC6B500DEC6B500DEC6B500DEC6B500EFDED600009400000094
      000000940000009400000094000052EF8C004AE7840029C64200009400000094
      00000094000000940000009400000000000000000000000000003939BD00214A
      F700295AFF002152FF00184AFF00184AFF00184AFF00184AF7001842EF001039
      CE000008AD006B6BD6000000000000000000000000007373D6000008B5001042
      F7001042F7000842F7000839F7000839F7000839EF000831EF000831D6000008
      A5007373CE00000000000000000000000000000000007B7B7B00101010001010
      1000101010007BD6940073CE8C006BCE84006BCE840063CE7B005ACE7B0052C6
      730052C6730052C66B004AC66B0042C6630042C6630039C65A00101010001010
      1000101010001010100010101000101010001010100018BD4200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000BD000000BD000000
      BD000000BD000000BD000000BD00000000000000000000000000000000000000
      00000000BD000000BD0000000000000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6B500DEC6B500DEC6
      B500DEC6B500DEBDB500DEBDB500DEBDAD00DEBDAD00EFDED6000094000042DE
      6B0039D65A0031D65A0039D6630052EF84004AE7840039DE6B0021C6420029C6
      4A0029C64A0018B53100009400000000000000000000000000009494E7000808
      B5002142EF00295AFF002152FF002152FF001852FF001852FF00184AFF00184A
      F7001042D6000010AD005252C600000000006B6BD6000008BD001042FF001042
      F7001042F7001042F7000839F7000839F7000839F7000839EF000831EF000829
      CE0000009C000000000000000000000000000000000010101000FFFFFF005252
      520052525200101010007BD6940073CE8C006BCE84006BCE840063CE7B005ACE
      7B005ACE7B0052C6730052C66B004AC66B0042C6630042C6630039C65A0031BD
      5A0031BD5A0029BD520029BD520021BD4A0021BD4A0018BD4200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000BD000000BD000000
      BD000000BD000000BD000000BD00000000000000000000000000000000000000
      00000000BD000000BD0000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00DEC6BD00DEC6BD00DEC6BD00DEC6
      B500DEC6B500DEC6B500DEBDB500DEBDB500DEBDAD00EFDED6000094000063FF
      A5005AF7940052EF8C0052EF8C004AEF84004AE784004AE784004AE784004AE7
      84004AE78C0031CE5A0000940000000000000000000000000000000000009494
      DE001021CE002963FF00215AFF002152FF002152FF002152FF002152FF00184A
      FF00184AF7001042DE000810AD002121AD000010BD00184AFF001042FF001042
      FF001042FF001042F7001042F7000839F7000839F7000839F7000839EF000831
      E7000018B5008484CE000000000000000000000000007B7B7B00101010001010
      1000101010008CD69C0084D69C0084D694007BCE8C006BCE84006BCE840063CE
      7B0063CE7B005ACE7B0052C6730052C66B004AC66B0042C6630042C6630039C6
      5A0039C65A0031BD5A0029BD520029BD520021BD4A0021BD4A00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      BD000000BD000000BD000000BD000000000000000000000000000000BD000000
      BD000000BD000000BD0000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6BD00DEC6BD00DEC6
      BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDB500EFDED600009400006BFF
      AD0063FF9C005AF79C0052F78C0052EF84004AEF840052EF840052EF8C0052EF
      8C0052EF940031CE5A0000940000000000000000000000000000000000006B6B
      D6001839E7002963FF00295AFF00295AFF00215AFF002152FF002152FF002152
      FF002152FF00184AF7001842E7000821CE00184AFF00184AFF00184AFF001042
      FF001042FF001042FF001042F7001042F7000839F7000839F7000839F7000839
      F7000018BD005A5AC60000000000000000000000000010101000FFFFFF005252
      520052525200101010008CD69C0084D69C0084D694007BCE8C0073CE8C006BCE
      84006BCE840063CE84005ACE7B005ACE730052C673004AC66B004AC66B0042C6
      630042C6630039C6630031C65A0029BD520029BD520021BD4A00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000BD000000BD000000BD00BD00BD00BD00
      BD00000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6BD00DEC6BD00DEC6
      BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500EFDED600009400000094
      00000094000000940000009400005AF7940052EF8C0039D65A00009400000094
      0000009400000094000000940000000000000000000000000000000000004A4A
      D600315AF700396BFF003163FF00295AFF00295AFF00295AFF00295AFF00295A
      FF002152FF002152FF00184AF700184AF700184AFF00184AFF00184AFF00184A
      FF001042FF001042FF001042FF001042F7001042F7001042F7000839F7000008
      B5004A4AC600000000000000000000000000000000007B7B7B00101010001010
      1000101010009CD6A50094D6A5008CD69C0084D69C0084D694007BCE8C0073CE
      8C0073CE8C006BCE840063CE84005ACE7B005ACE730052C673004AC66B004AC6
      6B004AC66B0042C6630039C6630031C65A0031BD520029BD5200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000BD000000BD000000BD00BD00BD00BD00
      BD00000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500EFDEDE00EFDED600EFDE
      D600EFDECE00EFDECE000094000063FF9C005AF78C0029CE4A0000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000007373
      E7000810C6003963F7004273FF003163FF003163FF00295AFF00295AFF00295A
      FF00295AFF00215AFF002152FF002152FF001852FF00184AFF00184AFF00184A
      FF00184AFF001042FF001042FF001042F7001042FF000839EF000000AD008C8C
      DE00000000000000000000000000000000000000000010101000FFFFFF005252
      520052525200101010009CD6A50094D6A5008CD69C0084D69C0084D694007BCE
      8C007BCE8C0073CE8C006BCE840063CE84005ACE7B005ACE730052C673004AC6
      6B004AC66B004AC66B0042C6630039C6630031C65A0031BD5200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BD00BD00BD00BD000000BD000000BD000000BD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DECEC600DECEC600DECEC600DECE
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDECE000094000063FF9C005AF7940031CE520000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000001818BD002139DE00427BFF00396BFF003163FF003163FF00295A
      FF00295AFF00295AFF00295AFF002152FF002152FF001852FF00184AFF00184A
      FF00184AFF00184AFF00104AFF00104AFF000831E7001010AD00000000000000
      0000000000000000000000000000000000000000000010101000FFFFFF005252
      520052525200101010009CD6A50094D6A5008CD69C0084D69C0084D694007BCE
      8C007BCE8C0073CE8C006BCE840063CE84005ACE7B005ACE730052C673004AC6
      6B004AC66B004AC66B0042C6630039C6630031C65A0031BD5200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BD00BD00BD00BD000000BD000000BD000000BD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDECE00009400006BFFAD0063FFA50039D65A0000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      000000000000000000006363D6000808BD00396BF7004273FF00396BFF003163
      FF002963FF00295AFF00295AFF00295AFF00215AFF002152FF002152FF00184A
      FF00184AFF00184AFF00184AFF000829D6002121B50000000000000000000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500A5DEAD009CD6A50094D6A5008CD69C0084D69C0084D6
      940084D694007BCE8C0073CE8C006BCE840063CE84005ACE7B005ACE730052C6
      730052C673004AC66B004AC66B0042C6630039C6630031C65A00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000BD000000BD00BD00BD000000BD000000BD000000BD000000
      BD00000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDB500DEBD
      AD00DEBDAD00EFDECE000094000000940000009400000094000000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001818BD002139DE004A7BFF00396B
      FF003163FF003163FF00295AFF00295AFF00295AFF002152FF002152FF001852
      FF00184AFF00184AFF000829D6002929B5000000000000000000000000000000
      0000000000000000000000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500A5DEAD009CD6A50094D6A5008CD69C0084D6
      9C0084D69C0084D694007BCE8C0073CE8C006BCE840063CE84005ACE7B005ACE
      73005ACE730052C673004AC66B004AC66B0042C6630039C66300008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000BD000000BD00BD00BD000000BD000000BD000000BD000000
      BD00000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDED600EFDECE00EFDED600FFFFF700FFFFF700FFF7EF00BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005252CE001018C6004273
      FF00396BFF003163FF003163FF00295AFF00295AFF00295AFF00215AFF002152
      FF00184AFF001029D6002121B500000000000000000000000000000000000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB500A5DEAD009CD6A50094D6A5008CD6
      9C008CD69C0084D69C0084D694007BCE8C0073CE8C006BCE840063CE84005ACE
      7B005ACE7B005ACE730052C673004AC66B004AC66B0042C66300008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      BD000000BD000000BD000000BD000000000000000000000000000000BD000000
      BD000000BD000000BD00BD00BD00BD00BD000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      BD00DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFF7EF00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000810BD004273
      FF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295AFF002152
      FF00184AF7001039D6000000AD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB500ADDEB500A5DEAD009CDEAD009CD6
      A5009CD6A50094D69C008CD69C0084D694007BD6940073CE8C006BCE840063CE
      840063CE84005ACE7B005ACE730052C673004AC66B004AC66B00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      BD000000BD000000BD000000BD000000000000000000000000000000BD000000
      BD000000BD000000BD00BD00BD00BD00BD000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7EF00FFF7EF00FFFFEF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004242CE003152EF004273
      FF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295A
      FF002152FF00184AEF001029BD001818B5000000000000000000000000000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500A5DEAD009CDE
      AD009CDEAD009CD6A50094D69C008CD69C0084D694007BD6940073CE8C006BCE
      84006BCE84006BCE840063CE7B005ACE7B0052C6730052C66B00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD00BD00BD00BD000000BD000000BD00BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000000000000000
      0000BD00BD00BD00BD000000BD000000BD000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00F7E7DE008463
      4A00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000808C6004A7BFF004273
      FF00396BFF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295A
      FF00215AFF001852FF00184AE7000818B5005252CE0000000000000000000000
      0000000000000000000000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500A5DE
      AD00A5DEAD009CDEAD009CD6A50094D69C008CD69C0084D694007BD6940073CE
      8C0073CE8C006BCE84006BCE840063CE7B005ACE7B0052C67300008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD00BD00BD00BD000000BD000000BD00BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000000000000000
      0000BD00BD00BD00BD000000BD000000BD000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00E7CECE00E7D6CE00E7CECE00DECE
      CE00DECECE00DECECE00DECEC600DECEC600DEC6BD00DEC6BD00DEC6BD00DEC6
      B500DEC6B500DEBDAD00DEBDAD00E7C6B500FFF7EF00FFF7F700F7E7DE008463
      5200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000005A5ADE00314AE7004A7BFF004273
      FF004273FF003973FF00396BFF00396BFF00396BFF00396BFF003163FF00295A
      FF00295AFF002152FF00184AF7001842DE000008AD009C9CE700000000000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB5000084000000420000004200000042
      0000004200000042000000420000004200000042000000420000004200000042
      00000042000000420000004200006BCE840063CE7B005ACE7B00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000BD000000BD00BD00BD00BD00BD00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00DECECE00DECECE00DECECE00DECE
      C600DECEC600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6B500DEBDB500DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFF7EF00FFF7F700F7E7D6008463
      4A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000808BD005284FF004A7BFF004273
      FF004273FF004273FF00396BFF00396BFF00294AEF004273FF00396BFF003163
      FF00295AFF00295AFF002152FF00184AF7001031CE000808B500000000000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB5000084000000420000004200000042
      0000004200000042000000420000004200000042000000420000004200000042
      00000042000000420000004200006BCE840063CE7B005ACE7B00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000BD000000BD00BD00BD00BD00BD00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00DECECE00DECECE00DECECE00DECE
      C600DECEC600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6B500DEBDB500DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFFFF700FFFFF700F7E7DE008463
      5200000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000008C8CE7002139DE005284FF004A7BFF004A7B
      FF004273FF004273FF00396BFF002952F7000808B5000810C6004273FF00396B
      FF00295AFF00295AFF002152FF00184AFF00184AEF000821B5003939C6000000
      0000000000000000000000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB5000084000021BD4A0031BD520042C6
      630042C6630052C6730063CE7B006BCE84007BCE94008CD69C0094D6A500A5DE
      AD00A5DEAD00ADDEB500004200006BCE84006BCE840063CE7B00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000FFFFFF00FFFFFF00000000000000000000000000FFFF
      FF00FFFFFF0000000000000000000000000000000000FFFFFF00FFFFFF000000
      0000000000000000000000000000FFFFFF00BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7EF00EFD6CE008C63
      5200000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002929CE00527BF7005284FF004A7BFF004A7B
      FF004A7BFF004273FF00396BFF000008BD00000000008484E7000810C6004273
      FF003163FF00295AFF002152FF002152FF00184AF7001842DE000008AD008C8C
      DE0000000000000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB5000084000018BD420021BD4A0031BD
      520031BD520042C6630052C6730063CE7B006BCE84007BCE94008CD69C0094D6
      A50094D6A500A5DEAD000042000073CE8C006BCE84006BCE8400008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000FFFFFF00FFFFFF00000000000000000000000000FFFF
      FF00FFFFFF0000000000000000000000000000000000FFFFFF00FFFFFF000000
      0000000000000000000000000000FFFFFF00BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DE
      D600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA59C0094736300AD8C
      8400000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000810CE006394FF005284FF00527BFF004A7B
      FF004A7BFF004273FF001029D6007B7BDE0000000000000000008484E7000818
      C6004273FF003163FF00295AFF002152FF00184AFF00184AF7001039CE000808
      B500000000000000000000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB5000084000018BD420018BD420021BD
      4A0021BD4A0031BD520042C6630052C6730063CE7B006BCE84007BCE94008CD6
      9C008CD69C0094D6A500004200007BD6940073CE8C006BCE8400008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA5
      9400A5847300A58C7B00A5846B00A57B6300B58C6300946B5200A5847B000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000007B7BE700314AE7006394FF005284FF005284FF00527B
      FF004A7BFF00315AF7002929C600000000000000000000000000000000007373
      DE001021CE003973FF002963FF002152FF002152FF00184AFF001842EF000821
      BD003939C600000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB5000084000018BD420018BD420018BD
      420018BD420021BD4A0031BD520042C6630052C6730063CE7B006BCE84007BCE
      94007BCE94008CD69C000042000084D69C0084D694007BCE8C00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5
      AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002929D6006B94FF006394FF005A8CFF005284FF00527B
      FF004A7BFF000008C60000000000000000000000000000000000000000000000
      00005A5AD6001829D600396BFF00295AFF002152FF00184AFF00184AF7001042
      DE000008B5008C8CDE0000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB5000084000018BD420018BD420018BD
      420018BD420018BD420021BD4A0031BD520042C6630052C6730063CE7B006BCE
      84006BCE84007BCE9400004200008CD69C0084D69C0084D69400008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBD
      B500BDA58C00F7DEBD00F7CE9400C69C6B009C7B730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000005252DE003952E7007BADFF006394FF005A8CFF005284
      FF002142E7005252DE0000000000000000000000000000000000000000000000
      0000000000003939CE001839DE00316BFF002152FF001852FF00184AFF00184A
      FF001039E7001010B5000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB5000084000000840000008400000084
      0000008400000084000000840000008400000084000000840000008C0000088C
      0800088C0800088C08000084000094D6A5008CD69C0084D69C00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD0000000000000000000000BD000000BD000000BD0000000000
      000000000000BD000000BD000000BD000000BD0000000000000000000000BD00
      0000BD000000BD000000BD00000000000000BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000004242D6002129D6005A7BF700739CFF005284
      FF000808C6000000000000000000000000000000000000000000000000000000
      000000000000000000002929C6002142EF002963FF002152FF00184AFF000821
      DE000808BD006B6BDE0000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDE
      B500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDE
      B500ADDEB500ADDEB500A5DEAD009CD6A50094D6A5008CD69C00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD0000000000000000000000BD000000BD000000BD0000000000
      000000000000BD000000BD000000BD000000BD0000000000000000000000BD00
      0000BD000000BD000000BD00000000000000BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A5A5EF004A4ADE000810CE001821
      D6008484E7000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001818C6001839E7000810CE002121BD008484
      DE00000000000000000000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDE
      B500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDE
      B500ADDEB500ADDEB500A5DEAD009CD6A50094D6A5008CD69C00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003131C600ADADE700000000000000
      000000000000000000000000000000000000000000007B7B7B00101010000084
      000000840000ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDE
      B500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDE
      B500ADDEB500ADDEB500ADDEB500A5DEAD009CD6A50094D6A5008CD69C000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      0000008400000084000000840000008400000084000000840000008400000084
      0000008400000084000000840000008400000084000000840000008400000084
      0000008400000084000000840000008400000084000000840000008400000084
      0000008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008C8C
      8C008C8C8C008C8C8C008C8C8C008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF0000008C8C8C008C8C8C008C8C8C008C8C8C008C8C8C000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFE7
      AD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      00007373730073737300FF000000FF000000FF0000008C8C8C008C8C8C008C8C
      8C008C8C8C000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      0000007B00000073000000730000007300000073000000730000007300000073
      0000007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF9C0000FF9C
      0000FFE7AD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000007373
      73008C8C8C008C8C8C00737373007373730073737300FF000000FF0000008C8C
      8C008C8C8C008C8C8C008C8C8C008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00004AD67B0031C65A0031C65A0031C65A0031C65A0031BD5A0031BD5A0029B5
      5200007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9C0800FFCE8C00F7BD
      8C00FF9C0000FFE7AD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000007373
      73009C9C9C009C9C9C008C8C8C008C8C8C008C8C8C007373730073737300FF00
      0000FF000000FF0000008C8C8C008C8C8C008C8C8C008C8C8C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BE78C0039D66B0039CE6B0039CE6B0039CE630039CE630031CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF9C0800FFC68400FFCE9C00FFCE
      9C00E7AD7300FF9C080000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000737373008C8C
      8C00ADADAD00ADADAD009C9C9C009C9C9C009C9C9C008C8C8C008C8C8C007373
      73007373730073737300FF000000FF0000008C8C8C008C8C8C008C8C8C000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940042D6730039D66B0039D66B0039D66B0039D66B0039CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF9C0800FFC67B00FFCE9C00FFC68C00FFC6
      8C00FFC68C00D69C6300FF9C0800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000737373009C9C
      9C00BDBDBD00BDBDBD00ADADAD00ADADAD00ADADAD009C9C9C009C9C9C008C8C
      8C008C8C8C008C8C8C007373730073737300FF000000FF0000008C8C8C008C8C
      8C008C8C8C008C8C8C0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF940042DE730039D66B0039D66B0039D66B0039D66B0039CE6B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF9C0800FFBD7B00FFCE9C00FFC68C00FFBD8400F7BD
      8400FFBD8400F7BD8400CE945200FF9408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000737373008C8C8C00ADAD
      AD00CECECE00737373007373730073737300BDBDBD00BDBDBD00ADADAD009C9C
      9C009C9C9C009C9C9C008C8C8C008C8C8C007373730073737300FF000000FF00
      0000FF0000008C8C8C008C8C8C00FFFFFF000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF9C004ADE730039D66B0039D66B0039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF9C0800FFBD7300FFC69400FFC68C00F7BD8400F7BD8400F7BD
      7B00F7B57B00F7B57B00E7AD7300C68C4A00F78C080000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000212121006363
      6300636363006363630063636300636363006363630063636300636363006363
      6300313131000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000737373009C9C9C00BDBD
      BD00DEDEDE0073737300FFFFFF00FFFFFF007373730073737300BDBDBD00ADAD
      AD00ADADAD00ADADAD009C9C9C009C9C9C008C8C8C008C8C8C00737373007373
      730073737300FF0000008C8C8C008C8C8C000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00007BEF9C004ADE7B0042D6730042D6730039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF941000FFBD6B00FFC68C00F7BD8400F7BD8400F7BD7B00F7B57B00F7B5
      7300F7B57300F7B57300F7B57300D69C6300CE8C4200F78C0800000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000737373008C8C8C00ADADAD00CECE
      CE0073737300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00737373007373
      730073737300BDBDBD00ADADAD00ADADAD009C9C9C009C9C9C008C8C8C008C8C
      8C008C8C8C0073737300737373008C8C8C000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000084F7A50052E77B0042DE730042DE730042D6730042D6730039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF9C
      1000FFBD7B00FFD6B500FFD6B500FFDEBD00FFCEA500F7B57300F7B57300F7B5
      7300F7AD6B00EFAD6B00CE945A00CE945A00BD845A00C68C4200EF8408000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B00FF7B7B00FF7B7B00BDBDBD0000000000000000000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000737373009C9C9C00BDBDBD007373
      7300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF007373730073737300BDBDBD00ADADAD00ADADAD009C9C9C009C9C
      9C009C9C9C008C8C8C008C8C8C008C8C8C000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940052E7840042DE730042DE730042DE730042D6730039D66B0039CE
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF9C1000F78C
      0800F7941800F7941000EF8C0000F7BD8400F7CE9C00F7B56B00F7AD6B00EFAD
      6B00EFAD6B00EFAD6300BD844A00E7840000DE7B0800DE7B1000DE7B0000E784
      0800000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B00FF7B7B00BD7B7B0039393900FF7B7B00FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF000000737373008C8C8C00ADADAD0073737300FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      FF000000FF00FFFFFF00FFFFFF007373730073737300BDBDBD00ADADAD00ADAD
      AD00ADADAD009C9C9C009C9C9C008C8C8C000000000000000000008C00000084
      000000840000008400000084000000840000008400000084000000840000007B
      00004AE77B004ADE7B0042DE730042DE730042DE730042DE730039D66B0039CE
      6300007300000073000000730000007300000073000000730000007300000073
      0000006B0000006B000000000000000000000000000000000000000000000000
      00000000000000000000F78C1800F7BD8400F7C69C00EFAD6B00EFAD6B00EFAD
      6300EFA56300EFA56300BD844A00EF8410000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B00FF7B7B00BDBDBD00C6C6C6007B393900FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF000000737373009C9C9C0073737300EFEFEF00EFEF
      EF00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF0073737300737373007373
      7300BDBDBD00ADADAD00ADADAD008C8C8C000000000000000000008C000094FF
      B5005AE7840042DE73004ADE730042DE730042DE730042DE730042DE730042DE
      730042DE7B0042DE7B0042DE730042DE730042DE730042DE730042D6730039D6
      6B0039CE6B0039CE630039CE630039CE630039CE630031C6630031C6630031C6
      630029B55200006B000000000000000000000000000000000000000000000000
      00000000000000000000FF942100F7BD8400F7C69400EFAD6300EFAD6300EFA5
      5A00EFA55A00EFA55A00B57B4200FF8C10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B006BEFEF0063BDBD0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000737373008C8C8C0073737300CECECE00CECECE00DEDE
      DE00DEDEDE00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000FF000000FF000000FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF007373730073737300BDBDBD008C8C8C000000000000000000008C000094FF
      B5007BEF9C005AE7840052E7840052E7840052E7840052E7840052E77B004AE7
      7B0052E77B004AE77B004ADE7B0042DE730042DE730042DE730042DE730042DE
      730042D66B0039D66B0039D66B0039D66B0039D66B0039D66B0039CE6B0031CE
      630029BD5200006B000000000000000000000000000000000000000000000000
      00000000000000000000FF9C2100F7BD7B00F7C69400EFA55A00EFA55A00EFA5
      5A00EF9C5200E79C5200B57B3900FF8C18000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B007BFFFF0063DEDE0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF000000737373008C8C8C0073737300BDBDBD00BDBDBD00BDBDBD00CECE
      CE00CECECE00DEDEDE00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00737373008C8C8C000000000000000000008C000094FF
      B5007BF79C0063EF8C005AEF8C005AEF8C005AEF840052E7840052E7840052E7
      840052E7840052E77B004AE77B004ADE7B0042DE7B0042DE730042DE730042DE
      730042DE730042D6730042D6730042D6730039D66B0039D66B0039D66B0031CE
      630029BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000FF942100EFB57B00F7BD8C00EFA55200EFA55200E79C
      5200E79C5200E79C4A00B57B3900F78C18000000000000000000000000000000
      0000000000000000000000940000009400000094000000940000009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B007BFFFF0063DEDE0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF0000008C8C8C0073737300DEDEDE00CECECE00CECECE00CECECE00BDBD
      BD00BDBDBD00CECECE00DEDEDE00EFEFEF00EFEFEF00EFEFEF000000FF000000
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00737373008C8C8C000000000000000000008C00009CFF
      B50084F7A50063EF8C0063EF8C0063EF8C005AEF8C005AEF8C005AEF840052E7
      840052E7840052E7840052E77B0052E77B004ADE7B0042DE7B0042DE730042DE
      730042DE730042DE730042D6730039D66B0039D66B0039D66B0039D66B0039CE
      630031BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000FF8C2100EFB57300EFBD8400E79C4A00E79C5200E79C
      4A00E7944A00E7944A00B5733100F78C18000000000000000000000000000000
      000000000000000000000094000031CE5A0031CE5A0018B53100009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B007BFFFF0063DEDE0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      00007373730073737300EFEFEF00EFEFEF00DEDEDE00DEDEDE00DEDEDE00CECE
      CE00CECECE00BDBDBD00CECECE00DEDEDE00DEDEDE000000FF000000FF00EFEF
      EF00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00737373008C8C8C00000000000000000000000000008C00009CFF
      B50084F7A5006BEF940063EF8C0063EF8C0063EF8C0063EF8C005AEF8C005AEF
      8C0052E7840052E7840052E7840052E77B0052E77B004ADE7B0042DE730042DE
      730042DE730042DE730042DE730042D6730039D66B0039D66B0039D66B0039CE
      6B0031BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000F78C2100EFAD7300EFBD8400E7944A00E79C4A00E794
      4A00E7944200E7944200B5733100EF8418000000000000000000000000000000
      000000000000000000000094000052EF94004AEF8C0029C65200009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B007BFFFF0063DEDE0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      000073737300FFFFFF00FFFFFF00FFFFFF00EFEFEF00EFEFEF00EFEFEF00DEDE
      DE00DEDEDE00CECECE000000FF00BDBDBD000000FF000000FF00CECECE00DEDE
      DE00DEDEDE00EFEFEF00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00737373008C8C8C0000000000000000000000000000000000008C00009CFF
      B5008CF7A50073F794006BF794006BEF94006BEF940063EF940063EF8C0063EF
      8C005AEF8C005AEF840052E7840052E7840052E77B004AE77B004ADE7B0042DE
      730042DE730042DE730042DE730042D6730042D6730039D66B0039D66B0039CE
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      00000000000000000000F7841800EFAD6B00EFB57B00E7944200E7944200E794
      4200E7943900DE8C3900B5732900EF7B18000000000000000000000000000000
      000000000000000000000094000052EF8C004AE7840029C64A00009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      000000000000000000007BBDBD007BFFFF0063DEDE0000424200000000000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000000000
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEF
      EF00EFEFEF00DEDEDE000000FF000000FF000000FF00BDBDBD00BDBDBD00CECE
      CE00CECECE00DEDEDE00DEDEDE00EFEFEF00EFEFEF00EFEFEF00EFEFEF007373
      73008C8C8C000000000000000000000000000000000000000000008C00009CFF
      B5008CF7AD008CF7A5008CF7A50084F7A50084F7A50084F7A50084F7A50084F7
      A5007BF79C0063EF8C005AEF840052E7840052E7840052E77B004AE77B004ADE
      7B0052E77B005AE784005AE7840052DE7B004ADE7B004ADE7B0042DE730039D6
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      00000000000000000000EF841800EFAD6B00EFB57300E7943900E7943900DE8C
      3900DE8C3900DE8C3100B56B2100E77B18000000000000000000009400000094
      000000940000009400000094000052EF8C004AE7840029C64200009400000094
      0000009400000094000000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      000000000000000000007BBDBD007BFFFF0063DEDE0000424200000000000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF000000FFFF
      0000FFFF0000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00EFEFEF000000FF000000FF00DEDEDE00CECECE00CECECE00BDBD
      BD00BDBDBD00CECECE00CECECE00DEDEDE00DEDEDE00DEDEDE00737373008C8C
      8C00000000000000000000000000000000000000000000000000008C0000ADFF
      C6009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFF
      B50094F7AD007BF79C005AEF8C0052E7840052E7840052E784004AE77B0042DE
      7B004AE784007BF79C0084F7A50084EFA5007BEF9C0073EF9C0073EF94006BEF
      94004ADE7B000073000000000000000000000000000000000000000000000000
      00000000000000000000EF7B1800E7A56300EFAD7300DE8C3900DE8C3900DE8C
      3100DE8C3100DE843100B56B2100E77B210000000000000000000094000042DE
      6B0039D65A0031D65A0039D6630052EF84004AE7840039DE6B0021C6420029C6
      4A0029C64A0018B5310000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000212121004242
      42004242420042424200426363009CDEDE0084BDBD0021424200424242004242
      4200424242000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000FFFF0000FFFF
      0000FF000000FF000000FF000000FF0000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000FF00EFEFEF00EFEFEF00DEDEDE00DEDEDE00CECE
      CE00CECECE00BDBDBD00BDBDBD00CECECE00CECECE00737373008C8C8C000000
      0000000000000000000000000000000000000000000000000000008C0000008C
      0000008C0000008C0000008C0000008C0000008C0000008C0000008400000084
      00009CFFB5007BF79C0063EF8C005AEF8C0052E7840052E784004ADE7B0042DE
      7300007B0000007B0000007B0000007B0000007B0000007B0000007300000073
      0000007300000073000000000000000000000000000000000000000000000000
      00000000000000000000E7731000E7A56300E7AD6B00DE8C3100DE8C3100DE84
      3100DE842900DE842900AD631800DE73210000000000000000000094000063FF
      A5005AF7940052EF8C0052EF8C004AEF84004AE784004AE784004AE784004AE7
      84004AE78C0031CE5A0000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000042424200CECECE00A5A5A50042424200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000FFFF0000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00EFEFEF00DEDE
      DE00DEDEDE00CECECE00CECECE00BDBDBD00737373008C8C8C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C005AEF8C005AEF840052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE731000E7A55A00E7A56B00DE842900DE842900DE84
      2900DE842100DE7B2100AD631800DE7321000000000000000000009400006BFF
      AD0063FF9C005AF79C0052F78C0052EF84004AEF840052EF840052EF8C0052EF
      8C0052EF940031CE5A0000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000042007B00DE0000009C0000004200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FFFF0000FF00
      0000FF000000FF000000009C9C0000636300FF000000FF000000FF000000FF00
      0000FF0000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEF
      EF00EFEFEF00DEDEDE00DEDEDE00737373008C8C8C0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C0063EF8C005AEF8C0052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE6B1000E79C5200E7A56300DE842100DE842900D67B
      2100D67B2100D67B2100AD631000DE7321000000000000000000009400000094
      00000094000000940000009400005AF7940052EF8C0039D65A00009400000094
      0000009400000094000000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000021003900BD0000009C0000002100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FFFF0000FF00
      0000FF000000FF00000000FFFF00009C9C00FF000000FF000000FF000000FF00
      0000FF000000FF000000FF0000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00EFEFEF00737373008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A50063EF940063EF8C005AEF8C005AEF840052E77B0042D6
      7300007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D6631000E79C5200E79C5A00DE7B2100D67B2100D67B
      1800D67B1800D6731800AD5A1000D66B21000000000000000000000000000000
      000000000000000000000094000063FF9C005AF78C0029CE4A00009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FF000000FFFF
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF00000000000000000000000000
      0000FFFFFF00737373008C8C8C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BEF940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000CE5A0800DE944A00E79C5200D67B1800D67B1800D673
      1800D6731000D6731000AD5A0800CE6B21000000000000000000000000000000
      000000000000000000000094000063FF9C005AF7940031CE5200009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF0000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000737373000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BF7940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD5A0800DE944200DE944A00D6731000D6731000D673
      1000D6731000D6730800AD5A0000CE6321000000000000000000000000000000
      00000000000000000000009400006BFFAD0063FFA50039D65A00009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFF0000FFFF0000FFFF0000FF000000FF000000FF00
      0000FF000000FF000000FF000000009C9C0000636300FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7A50073F794006BEF940063EF940063EF8C0052E7840042D6
      7300008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD520800DE944200E7A56300DE843100D67B2100D66B
      0800CE6B0000CE6B0000AD520000C65A21000000000000000000000000000000
      0000000000000000000000940000009400000094000000940000009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FFFF0000FFFF
      0000FF000000FF000000FF00000000FFFF00009C9C00FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7AD008CF7A5008CF7A50084F7A50084F7A5007BEF9C0052DE
      7B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5520800D67B2100DE8C3900DE8C3900DE8C3900DE8C
      3100D67B2100D6731000B55A0000C65A18000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF0000FF000000FF000000FF000000FF000000FF0000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000ADFFC6009CFFB5009CFFB5009CFFB5009CFFB50094FFB50094FFB50094FF
      AD00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B56B2900B5521800AD4A1000AD4A1000AD4A1000A54A
      1000AD4A1800AD4A1800AD4A1800C66B31000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFF0000FFFF0000FFFF0000FF000000FF0000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000008C0000008C0000008C0000008C0000008C000000840000008400000084
      0000008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A007B5A4A007B5A4A007B5A4A00AD948C00BDADA5008C8C84008C84
      7B00C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200A5847B008C8484006363630063636300636363006363
      63006363630063636300636363006363630063636300636363008C848400A58C
      84007B5A4A007B5A4A007B5A4A00000000000000000000000000000000000000
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A007B5A4A007B5A4A007B5A4A007B5A4A007B5A4A007B5A4A007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7DEC600F7DEC600F7DEC600F7E7D6005A7BEF008C94A500CEC6
      C6008C8C8400BDBDBD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFF7EF005A5A5A00DEDEDE00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00D6D6DE00F7FFFF00FFFFFF00FFFFFF00FFFFFF0073737300F7EF
      DE00F7D6BD00F7DEBD007B5A4A00000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7DEC600F7DEC600F7DEC600F7D6BD00F7D6BD00F7DEBD007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5521000AD4A0800A5420800A5420800A5420800A542
      0800A5420800A5421000A5421000BD5218000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7E700FFF7E700F7EFDE005A84F7002973FF004AADFF00E7E7
      E700CECEC600B5B5B50000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFFFFF005A5A5A00E7E7E700FFFFFF00FFFFFF00FFFF
      FF00B55A2100AD948400C6C6CE00FFFFFF00FFFFFF00FFFFFF0073737300FFF7
      EF00FFEFDE00F7DEC6007B5A4A00000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7E700FFF7E700FFEFDE00FFEFDE00FFEFDE00F7DEC6007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AD420000DE8C2900D67B1800D6730800CE6B0800CE6B
      0000C6630000BD630000AD520000BD4A10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      E700FFF7E700FFF7E700F7EFE7005A84F700297BFF0052B5FF006BD6FF005ABD
      FF00ADADAD009C9C9C0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFFFFF005A5A5A00E7E7E700FFFFFF00FFFFFF00E7CE
      BD0094210000A5390000ADB5BD00E7E7E700FFFFFF00FFFFFF0073737300FFFF
      F700FFF7E700F7DECE007B5A4A00000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00AD84840094635A00B58C8C00FFF7EF00FFF7EF00FFF7
      E700FFF7E700FFF7E700FFF7E700FFF7E700FFEFE700FFF7DE00F7DEC6007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AD4A0000DE8C3900DE9C5200D6731000D6731000D673
      0800D66B0800D66B0000AD520000C65210000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00F7EFE700527BF700297BFF005AB5FF006BD6FF005AC6FF00398C
      FF004273FF00D6D6CE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEDEDE00FFFFFF00FFFFFF00A539
      0000A5390000A5310000AD6B4A00ADB5BD00FFFFFF00FFFFFF0073737300FFFF
      F700FFF7E700F7E7CE007B5A4A00000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00F7EFE700A56B6B00AD7B7B00844A4A00EFDED600FFF7EF00EFDE
      CE009C736B00DEC6BD00FFF7E700FFF7E700FFF7E700FFF7E700F7DECE007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B54A0000DE944200E79C5200D6731000D6731000D673
      1000D6731000D6730800AD5A0000CE5A10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00EFE7DE004A6BEF00317BFF005ABDFF006BD6FF005ABDFF00398CFF00295A
      EF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEDEDE00FFFFFF00BD734A00A531
      0000A5390000A5390000AD310000A59C9400B5BDBD00FFFFFF0073737300FFFF
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00FFF7EF00EFE7DE0094636300A573
      7300E7CEC600CEB5AD00B5848400F7D6D600A5737300946B6B00BD9C9C009463
      6300E7ADAD007B4A4A00E7D6CE00FFF7E700FFF7E700FFF7E700F7E7CE007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD5A0000E7944200E79C5A00D67B1800D67B1800D673
      1800D6731000D6731000AD5A0800CE6310000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700F7F7
      EF0094948C005A7394004AADF7006BDEFF005ABDFF00398CFF00396BF700BDB5
      BD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEE7E700DEBDA5009C290000A531
      0000AD735200AD390000AD390000AD4A0000A5ADB500D6D6D6007B7B7B00FFFF
      F700FFF7EF00F7E7D6007B5A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00FFF7EF00AD7B7B00E7C6C6009C63
      63008C5A5A00B57B7B00EFBDBD00E7C6C600CEA5A500A56B6B00B5848400FFCE
      CE00E7BDBD009C737300DECEBD00FFF7E700FFF7E700FFF7E700F7E7CE007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5630000E7944A00E7A55A00DE7B2100D67B2100D67B
      1800D67B1800D67B1800AD5A1000D66310000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFFF
      F700F7F7EF00B5B5B5008C8C8C0084848C0084848C0084848400ADADAD00E7E7
      DE008C8C8C00E7DED6007BA5B5004AB5FF00398CFF004273FF00EFE7E700AD94
      8C00000000000000000000000000000000000000000084635200846352008463
      4A0084634A0084634A0084634A0084634A00845A4A00845A4A00845A4A00845A
      4A007B5A4A008C635200FFFFFF0063636300CEC6C600A5310000AD390000A542
      0800DEEFFF00D6A58400AD390000AD420000AD6B3900A5ADB50073737300FFFF
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700F7EFE700B58C8C00F7DEDE00E7CE
      CE00CE9C9C00EFC6C600E7C6C600DEBDBD00E7C6C600CEA5A500D6ADAD00DEB5
      B500E7C6C6008C5A5A00F7EFE700FFF7EF00FFF7E700FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD630000E79C5200E7A56300DE842100DE842900DE7B
      2100D67B2100D67B1800AD631000D66B100000000000000000000021E7000021
      E7000021DE000018D6000018D6000018CE000010C6000010BD000010BD000008
      B5000008AD000000A5000000A500000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700DED6
      D6007B7B8400B5AD9400EFCE9C00F7CE8C00F7CE8C00F7D6A500C6B5A5004A52
      5A0094949400EFEFEF00EFE7DE004A73AD003963EF00EFEFEF00FFEFE7007B5A
      4A00000000000000000000000000000000000000000084635200FFE7D600F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DEC600F7DE
      C600F7DEC600946B5200FFFFFF0063636300AD420000AD390000AD390000BDBD
      B500F7F7FF00F7FFFF00BD632100AD420000B5420000A58C7B005A5A5A00FFF7
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700B58C8C00E7CECE00E7CE
      CE00E7CECE00E7CECE00E7CECE00E7CECE00E7CECE00E7CECE00E7C6C600DEBD
      BD00DEBDBD007B4A4A00CEB5AD00D6C6BD00F7E7DE00FFF7EF00F7E7D6007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE6B0800E79C5A00E7AD6B00DE842900DE842900DE84
      2900DE842900DE842100AD631800DE6B100000000000000000000029EF00186B
      F700185AF700185AF7001052F700104AF7000842F7000842F7000039F7000031
      F7000029F7000029F7000000A500000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700DEDEDE008484
      8400E7C69400FFCE8C00F7CE9400EFCE9400F7CE9C00F7D6A500F7CE8C00F7D6
      9C0063636B009C9C9C00949494009C9C8C00EFE7E700FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000084635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700946B5200FFFFFF0094421000AD420000B542000094735A00C6CE
      CE00BDBDBD00BDC6C600BDBDBD00B5420000B54A0000BD4A000052525200CEC6
      C600FFFFF700F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700F7EFEF00DEC6C600BD949400A57B7B00EFDE
      DE00E7C6C600E7CECE00E7CECE00E7CECE00E7C6C600DEC6C600E7C6C600E7CE
      CE00DEB5B5009C636300C68C8C00CE949400AD8C8400FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E76B0800E7A55A00EFAD7300DE8C3100DE8C3100DE84
      3100DE842900DE842900AD632100DE73100000000000000000000029EF00298C
      FF00217BFF00186BFF00186BFF001063FF00105AFF000852FF00084AFF000039
      FF000031FF000029F7000008AD00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700F7F7F700848C8C00E7CE
      9C00F7D69400EFCE9C00EFCE9400EFCE9400EFCE8C00EFC68C00F7D6A500F7D6
      9C00F7CE9C004A525A00DEDED600E7E7D600FFF7EF00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000084635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7E700946B5A00FFFFFF00CE845200B54A00008C4A18005A5A63005A5A
      5A005A5A5A005A5A5A005A6363008C634200BD4A0000BD520000C6631800ADAD
      A500D6D6CE00F7EFDE0084634A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700C69C9C00CE949400AD737300D6B5B500E7CE
      CE00E7D6D600E7D6D600E7D6D600D6ADAD00DEB5B500E7C6C600DEC6C600E7C6
      C600E7C6C600D6ADAD00E7BDBD00DEADAD009C636300FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E7730800E7A56300EFB57B00E78C3900DE8C3900DE8C
      3100DE8C3100DE843100AD6B2100E773100000000000000000000029F700298C
      FF00298CFF002184FF00217BFF00217BFF002173FF00186BFF00186BFF001863
      FF00105AFF000839F7000008AD00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700CEC6C600B5A58C00FFDE
      A500F7D6A500F7DEA500F7D6A500F7D6A500EFD69C00EFCE9400EFCE8C00F7D6
      A500F7CE9400B5AD9C00C6BDBD00FFFFF700FFF7EF00FFF7EF00F7E7D600845A
      4A0000000000000000000000000000000000000000008C635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00946B5A00FFFFFF00DEAD8C00CE7B4200F7F7F700FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DE945A00BD520000C6520000CE7B
      3100B5ADAD00DED6C60094736300000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700BD8C8C00FFEFEF00EFE7E700EFE7E700E7C6
      C600EFDEDE00EFDEDE00B5848400F7E7E700FFEFEF00EFC6C600E7C6C600DEC6
      C600E7C6C600DEBDBD00E7C6C600EFC6C600A5737300FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EF7B1000EFAD6300EFB57B00E7943900E7944200DE8C
      3900DE8C3900E78C3100B56B2900E773100000000000000000000031FF000029
      F7000029EF000021EF000021E7000021DE000018D6000018D6000018CE000010
      C6000010C6000010BD000008B500000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5AD00DECE9C00F7DE
      AD00F7DEAD00F7DEAD00F7DEAD00F7DEAD00F7DEAD00EFD69C00EFCE9C00EFCE
      8C00F7DEB500EFD6A5008C8C9400FFFFF700FFF7EF00FFF7EF00F7E7D600845A
      4A0000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF009C6B5A00FFFFFF00FFEFDE00FFFFF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFF7EF00CE732900BD520000C65A
      0000CE844200B5ADA50094736B00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00BD949400FFFFFF00F7E7E700EFDEDE00E7C6
      C600F7E7E700C6ADAD00DEC6C600FFFFF700FFFFF700FFF7F700D6ADAD00E7C6
      C600E7C6C600E7C6C600AD8484009C736B00E7D6CE00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F77B1000EFAD6B00EFBD8400E7944200E7944200E794
      4200E7943900E78C3900B5732900EF7B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF0094949400F7DEAD00F7E7
      BD00F7E7BD00F7EFC600F7E7BD00F7E7B500F7DEAD00F7DEAD00EFD69C00EFCE
      9400F7D6A500F7D69C008C8C9400FFFFF700FFF7EF00FFF7EF00F7E7D6008463
      4A0000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00FFF7
      EF00FFF7EF009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFE7D600C6631000C65A
      0000CE630000CE844A008C7B7300000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00E7C6C600CE949400CEA5A500FFEFEF00E7C6
      C600F7E7E700CEADAD00946B6B00F7EFEF00FFF7F700D6B5B500D6B5B500E7CE
      CE00E7C6C600EFCECE00844A4A00CEADAD00FFF7EF00FFF7EF00F7E7D6008463
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F7841000EFAD7300EFBD8C00E7944A00E79C4A00E794
      4A00E7944200E7944200B5733100EF7B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF0094949C00FFE7B500FFEF
      CE00FFF7D600FFEFCE00FFEFCE00F7EFC600F7E7BD00F7DEAD00F7DEA500EFD6
      9C00F7D6A500F7D69C008C949400FFFFF700FFF7EF00FFF7EF00F7E7D600845A
      4A0000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFF7F700FFF7
      EF00FFF7EF009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00E7DED600DECEC600E7D6CE00E7D6D600EFC69C00C663
      0000C65A0000CE6B18009C948C00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00CE9C9C00E7D6D600E7C6
      C600F7E7E700F7EFEF00AD7B7B00945A5A00AD7B7B00DEBDBD00EFD6D600E7CE
      CE00E7C6C600E7CECE00B58C8C00945A5A00EFDED600FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF8C1000EFB57300EFC68C00E79C4A00E79C5200E79C
      4A00E79C4A00E79C4A00AD733100F77B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00B5B5B500DECEAD00FFF7
      DE00FFF7DE00FFFFEF00FFF7E700FFEFCE00F7EFC600F7E7B500F7DEAD00EFD6
      9C00F7D6A500E7CE9C0094949C00FFF7EF00FFF7EF00FFFFEF00F7E7D600845A
      4A000000000000000000000000000000000000000000946B5200FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700FFFF
      F700FFF7F7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00BDA59400A5847300A58C7B00A5846B00BDA59400E7A5
      6300CE630000D6731000BDBDBD00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00F7DEDE00CEA5A500FFEFEF00EFE7
      E700E7C6C600F7EFEF00FFEFEF00F7E7E700F7E7E700EFDEDE00E7D6D600E7C6
      C600E7CECE00E7CECE00F7D6D600B5848400EFD6CE00FFFFEF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF8C1000EFB57B00F7C69400EF9C5200EFA55200E79C
      5200E79C5200E79C4A00B5733900F78410000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDE00B5AD9C00FFFF
      E700FFFFF700FFFFFF00FFFFF700FFF7D600FFEFCE00F7E7BD00F7DEAD00F7D6
      A500FFDEA500ADA59400C6C6C600FFF7F700FFF7EF00FFF7EF00F7E7DE008463
      4A000000000000000000000000000000000000000000946B5200FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEB5AD00C6AD9C00FFF7E700FFE7BD00FFD69C00DEC6
      A500E79C5A00EF84210000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00DEB5B500FFFFFF00FFF7F700FFFF
      FF00F7E7E700DEBDBD00EFDEDE00EFE7E700EFDEDE00EFD6D600E7C6C600EFCE
      CE00CEADAD00BD9C9C00D6B5B500B5848400FFF7EF00FFF7EF00F7E7DE008463
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF941000F7BD7B00F7C69C00EFA55A00EFA55A00EFA5
      5A00EF9C5200EF9C5200B57B4200FF8C10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5AD00E7E7
      C600FFFFEF00FFFFF700FFFFEF00FFF7DE00FFEFCE00F7E7BD00F7DEAD00F7DE
      A500E7CE9C007B848C00FFF7EF00FFFFF700FFF7EF00FFF7F700F7E7DE008463
      52000000000000000000000000000000000000000000946B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEBDB500BDA58C00F7DEBD00F7CE9400C69C6B009C84
      7300FFFFF700FFC6940000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFEFEF00D6ADAD00DEC6C600CE9C
      9C00D6BDBD00F7F7F700E7CECE00E7C6C600E7CECE00E7C6C600EFD6D600D6B5
      B500BD9C9C00E7D6CE00D6B5B500F7E7DE00FFF7EF00FFF7F700F7E7DE008463
      5200000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF941000F7BD8400F7CEA500EFA56300EFAD6300EFA5
      5A00EFA55A00EFA55A00B57B4200FF8408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F7009C9C
      9C00EFE7CE00FFFFEF00FFFFEF00FFF7DE00FFEFCE00FFE7BD00FFE7AD00E7CE
      A50084848400E7DEDE00FFFFF700FFFFF700FFF7EF00FFF7F700F7E7D6008463
      4A000000000000000000000000000000000000000000946B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00D6CEC600B58C7300F7D69C00CE9C6B00A58473000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFEFEF00FFEFEF00FFFF
      FF00DEBDBD00E7CECE00FFF7F700E7CECE00CEADAD00DEC6C600F7E7E700DEC6
      C600D6B5B500FFFFF700FFFFF700FFFFF700FFF7EF00FFF7F700F7E7D6008463
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F78C1000F7BD8C00F7CEAD00EFAD6B00EFAD6B00EFAD
      6300EFA56300EFA56300B5844A00EF8408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7
      F700A5A5A500B5AD9C00E7DEBD00FFF7C600FFEFBD00E7D6AD00B5A59400848C
      8C00DEDEDE00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700F7E7DE008463
      520000000000000000000000000000000000000000009C6B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00D6C6BD00B5946B00CEA56B00A5847300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00F7DEDE00EFDEDE00FFF7F700C69C9C00F7E7E700C69C9C00E7CECE00C69C
      9C00E7C6C600FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700F7E7DE008463
      5200000000000000000000000000000000000000000000000000FF940800F78C
      0800F7940800F78C0000EF840000F7BD7B00F7BD8400F7B57300F7AD6B00EFAD
      6B00EFAD6B00EFAD6300B57B4A00E77B0000DE7B0000DE7B0800DE7B0000E77B
      0000FFD6AD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00D6D6D600A5A5AD008C8C9400848C8C009C9CA500BDBDBD00F7F7
      F700FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7EF00EFD6CE008C63
      520000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEBDB500A57B5A00A584730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFEFEF00DEB5B500D6A5A500FFF7F700FFFFFF00FFFFF700CEADAD00F7DE
      DE00FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7EF00EFD6CE008C63
      520000000000000000000000000000000000000000000000000000000000FF94
      0000FFC68C00FFD6BD00FFCEA500F7BD7B00F7BD7B00F7B57B00F7B57300F7B5
      7300F7AD6B00EFAD6B00CE945A00D69C6300E7A56B00EFA55A00EF840000FFDE
      AD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DE
      D600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA59C0094736300AD8C
      840000000000000000000000000000000000000000009C6B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DED600DECE
      C600E7D6CE009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B5948C00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DE
      D600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA59C0094736300AD8C
      8400000000000000000000000000000000000000000000000000000000000000
      0000FF940000FFCE9C00FFDEC600FFBD8400F7BD8400F7BD7B00F7B57B00F7B5
      7300F7B57300F7B57300F7B57300F7B57300EFAD6300EF840000FFDEA5000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA5
      9400A5847300A58C7B00A5846B00A57B6300B58C6300946B5200A5847B000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA59400A584
      7300A58C7B009C735A009C735A009C735A009C735A009C735A009C6B5A00946B
      5A00946B5A00946B5A00AD948400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA5
      9400A5847300A58C7B00A5846B00A57B6300B58C6300946B5200A5847B000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFE7AD00FF940000FFCE9C00FFDEC600FFC68C00F7BD8400F7BD8400F7BD
      7B00F7B57B00F7B57300F7B57B00F7B56B00F78C0000FFDE9C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5
      AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B00000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5AD00C6AD
      9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5
      AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFE7AD00FF9C0000FFCE9C00FFDEC600FFC68C00FFBD8400F7BD
      8400F7BD7B00F7BD8400F7B57300FF940000FFDE9C0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBD
      B500BDA58C00F7DEBD00F7CE9400C69C6B009C7B730000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBDB500BDA5
      8C00F7DEBD00F7CE9400C69C6B009C7B73000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBD
      B500BDA58C00F7DEBD00F7CE9400C69C6B009C7B730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFE7A500FF9C0000FFD6A500FFDEC600FFC68C00FFC6
      8400FFC68C00F7BD8400FF940000FFDE9C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CEC600B58C
      7300F7D69C00CE9C6B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFE7A500FF9C0000FFD6AD00FFDEC600FFCE
      A500FFC68C00FF9C0000FFDE9C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6BD00B594
      6B00CEA56B00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFE79C00FF9C0000FFD6B500FFD6
      AD00FF9C0000FFDE940000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBDB500A57B
      5A00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFE79C00FF9C0800FFA5
      0800FFDE8C000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B5948C00A584
      7300000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFDE9400FFDE
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A009C735A009C73
      5A009C735A009C735A009C6B5A00946B5A00946B5A00946B5A00AD9484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003139CE004A4A
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B5B5B5007B7B7B0063636300636363000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E7BD
      9400CE8C4A00BD632100B5521800AD522100BD6B4A00D6AD9C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000003942CE001029D600184A
      FF000000A5008C8CD6000000000000000000000000000008B5000008AD000000
      9C00A5ADEF00EFEFEF007B7B7B009C9C9C00ADADAD009C9C9C006B6B6B009494
      9400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000EFDEDE00DEBD
      BD00CEADAD00E7D6D600EF8C1000EFB57B00DEC6C600DEA56B00CE6B0800CE63
      0000CE731800D67B2900D67B2900CE732100BD5210009C390000AD5A31000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000808A5002152F7002163
      FF00215AFF000818BD004242AD00000000000000AD001042EF00104AFF00084A
      FF000000A500BDBDBD00E7E7E700DEDEDE00B5B5B500949494006B6B6B008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFEFEF00EFBDBD00D6A5A500DEADAD00DEAD
      AD00DEA5A500EFDEDE00F7941000EF840000E78C2100DE730000E7943900EFAD
      6300EFA56300EFA55A00DE8C3900C6631000AD4A0000AD420000BD633100D6A5
      8C000000000000000000000000000000000000000000FFD68C00FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FFD68C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000D6D6D600949494009494940094949400CECECE0094949400949494007B7B
      7B009C9C9C00D6D6D60000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000008484D6000821CE002963
      FF00215AFF00215AFF000821C60000009C001042EF00104AFF00104AFF001042
      EF000010B500DEDEDE00FFFFFF00CECECE00B5B5B50094949400636363008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E7CECE00E7BDBD00F7CECE00F7CECE00EFBDBD00E7B5
      B500DEADAD00EFDEDE00FF9C1000F79C2900EF840000F7B56B00F7B57B00F7B5
      7300EFAD6B00D67B1800C65A0000CE7B3100CE947B00CEB5AD00EFEFEF000000
      00000000000000000000000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009C9C
      9C00A5A5A500E7E7E700CECECE00ADADAD0094949400D6D6D600D6D6D600A5A5
      A50094949400848484008C8C8C00CECECE000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000808B500184A
      EF002963FF00215AFF00215AFF001842EF001852FF00184AFF001042EF000018
      C6005252AD00EFEFEF00FFFFFF00CECECE00B5B5B500949494006B6B6B008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EFBDBD00F7CECE00FFDEDE00F7CECE00F7C6C600EFBDBD00E7B5
      B500DEADAD00EFDEDE00FF9C1000FFBD6300FFCE9400FFC68C00F7BD8400F7B5
      7300DE7B0800D6731000DEB59400CEB5B500A57B7B00845252006B3939000000
      00000000000000000000000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C0000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000ADADAD00A5A5A500DEDE
      DE00F7F7F700F7F7F700C6C6C600A5A5A500ADADAD00EFEFEF00D6D6D6009C9C
      9C00A5A5A500ADADAD009C9C9C008484840084848400C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000808
      9C001839DE002963FF002152FF002152FF001852FF001852FF000008AD005A5A
      BD00C6C6C600EFEFEF00FFFFFF00CECECE00B5B5B500949494006B6B6B008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7DEDE00F7C6C600FFE7E700FFD6D600F7CECE00EFC6C600EFBDBD00E7AD
      AD00DEA5A500EFD6D600FF9C1000FFBD5A00FFCE9C00FFCE9400FFC68C00EF8C
      0800E78C2100E7C6B500BD949400A57B7B00A57373009C7373009C7B7B00B59C
      9C000000000000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C0000000000000000000000000000000000000000
      0000000000000000000000000000B5B5B5009C9C9C00DEDEDE00F7F7F700F7F7
      F700F7F7F700F7F7F700ADADAD009C9C9C009C9C9C00EFEFEF00B5B5B5008C8C
      8C00A5A5A500A5A5A500A5A5A500ADADAD00A5A5A500848484007B7B7B00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000212194001842E700295AFF002152FF00215AFF001031DE0029299C000000
      000094949400F7F7F700F7F7F700CECECE00B5B5B500949494006B6B6B007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFE7E700FFD6D600F7D6D600FFDEDE00FFE7E700FFDE
      DE00FFD6D600F7DEDE00FF9C1000FFBD5A00FFD6A500FFCEA500FFC68C00F78C
      0000EF9C3900E7CECE00C6948C00D6AD8C00DEB58400E7AD6B00E7A55A00EFA5
      4A00FFB54A00FFAD3100FFAD31000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C0000000000000000000000000000000000000000
      000000000000BDBDBD009C9C9C00D6D6D600F7F7F700F7F7F700F7F7F700F7F7
      F700D6D6D600DEDEDE00BDBDBD009C9C9C0094949400D6D6D600E7E7E7009494
      94008C8C8C008C8C8C009C9C9C00A5A5A500ADADAD00ADADAD00A5A5A5008C8C
      8C0073737300ADADAD0000000000000000000000000000000000000000000000
      000008089400316BFF002963FF002963FF00215AFF00215AFF000000A500A5A5
      DE008C8C8C00FFFFFF00FFFFFF00D6D6D600B5B5B50094949400636363007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFE7E700FFF7F700EFD6D600D6ADAD00CE9C9C00BD8C
      8C00BD848400E7CECE00FF9C1000FFA52900FFAD3900FFA52100FFA51800FF94
      0000F78C0000E7943900D6BDB500E7943900F78C0000FF940000FFA51800FFA5
      2100FFAD3900FFA52900FFA518000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C000000000000000000000000000000000000C6C6
      C600A5A5A500D6D6D600F7F7F700F7F7F700F7F7F700F7F7F700DEDEDE00DEDE
      DE00F7F7F700FFFFFF00BDBDBD00A5A5A5009C9C9C00F7F7F700E7E7E7009494
      94009C9C9C009C9C9C008C8C8C008C8C8C009C9C9C00A5A5A500ADADAD00ADAD
      AD00ADADAD008C8C8C007B7B7B00000000000000000000000000000000000000
      00000818AD003973FF00316BFF001029CE002152FF002963FF002152FF000808
      9C00A5A5BD00FFFFFF00E7E7E700BDBDBD009494940073737300636363006B6B
      6B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFE7E700F7EFEF00E7BDBD00EFC6C600F7C6C600EFC6C600E7B5
      B500DEADAD00EFD6D600FFA52900FFA52900FFAD4200F7B55200F7B56B00F7BD
      7B00EFBD9400DEB59400BD8C8400D6BDBD00E7943100F78C0000FFC68C00FFCE
      A500FFD6A500FFBD5A00FFA518000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C00000000000000000000D6D6D600A5A5A500CECE
      CE00F7F7F700F7F7F700F7F7F700F7F7F700DEDEDE00DEDEDE00F7F7F700F7F7
      F700F7F7F700FFFFFF00BDBDBD009C9C9C0094949400FFFFFF00E7E7E7009494
      94009C9C9C009C9C9C009C9C9C00A5A5A500949494008C8C8C0094949400ADAD
      AD00ADADAD00B5B5B50073737300000000000000000000000000000000002121
      AD00294AEF003973FF001831D60029299C00000094001842EF002963FF001031
      DE004242A500EFEFEF00D6D6D600CECECE00B5B5B50094949400737373006363
      6300000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFDEDE00F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500EFD6D600EFD6D600E7C6C600DEBDBD00D6B5B500CEA5
      A500C69C9C00BD8C8C00BD949400D6BDAD00DE841800EF8C0800FFC68C00FFCE
      9400FFCE9C00FFBD5A00FFA518000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C000000000000000000009C9C9C00F7F7F700F7F7
      F700F7F7F700F7F7F700DEDEDE00DEDEDE00F7F7F700F7F7F700F7F7F700F7F7
      F700F7F7F700FFFFFF00BDBDBD009C9C9C0094949400FFFFFF00E7E7E7009494
      9400949494009C9C9C009C9C9C009C9C9C00A5A5A500A5A5A5009C9C9C008C8C
      8C008C8C8C00A5A5A50073737300000000000000000000000000000000000008
      A5003163EF002952EF0010109C00000000000000000000009C00184AEF00216B
      FF000008A500F7F7F700D6D6D600CECECE00B5B5B5009C9C9C00848484006B6B
      6B006B6B6B000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFD6D600FFE7E700FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEA5A500DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00C69C9C00D6BDBD00DEAD9400D6731000DE7B0800F7B57300F7BD8400FFC6
      8C00FFCE9400FFBD6300FF9C10000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C000000000000000000009C9C9C00F7F7F700F7F7
      F700DEDEDE00DEDEDE00EFEFEF00F7F7F700F7F7F700F7F7F700F7F7F700F7F7
      F700F7F7F700FFFFFF00B5B5B5009494940094949400FFFFFF00E7E7E7008C8C
      8C0094949400949494009C9C9C009C9C9C009C9C9C009C9C9C00A5A5A500A5A5
      A500A5A5A5009494940073737300000000000000000000000000000000005A5A
      BD001831D6001018BD009494DE000000000000000000FFFFFF000008B500184A
      FF000010BD00EFEFEF00CECECE00CECECE00B5B5B500A5A5A5008C8C8C007373
      7300636363007B7B7B0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFDEDE00FFD6D600F7CECE00F7C6C600F7C6C600F7CE
      CE00EFCECE00EFC6C600EFBDBD00E7B5B500DEADAD00E7BDBD00EFCECE00E7CE
      CE00DEAD8C00D67B3900C65A0000D67B1800EFAD6B00F7B57300F7B57B00F7B5
      6B00EF840000F79C2900FF9C10000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C000000000000000000009C9C9C00DEDEDE00DEDE
      DE00EFEFEF00F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700FFFF
      FF00FFFFFF00FFFFFF00B5B5B5008C8C8C0094949400FFFFFF00EFEFEF008C8C
      8C009494940094949400949494009C9C9C009C9C9C009C9C9C009C9C9C00A5A5
      A500A5A5A500A5A5A50073737300000000000000000000000000000000000000
      00008C8CDE003131BD00000000000000000000000000ADADAD00DEDEDE004242
      C6007B7BC600DEDEDE00CECECE00CECECE00BDBDBD00A5A5A500949494007B7B
      7B0073737300636363009C9C9C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFDEDE00FFDEDE00FFEFEF00FFF7F700E7CECE00DEB5B500CE9C
      9C00C68C8C00BD8C8C00BD848400B5848400C6A5A500C6846B00B5522100AD42
      0000AD4A0000C6631000DE8C3900EFA55A00EFA56300EFAD6300E7943900DE73
      0000EF942900EF840000F79410000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C000000000000000000009C9C9C00F7F7F700F7F7
      F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B5B5B5008C8C8C0094949400FFFFFF00EFEFEF008C8C
      8C00949494009494940094949400949494009C9C9C009C9C9C009C9C9C009C9C
      9C00A5A5A500A5A5A50073737300000000000000000000000000000000000000
      000000000000000000000000000000000000D6D6D600ADADAD00F7F7F700EFEF
      EF00E7E7E700D6D6D600CECECE00CECECE00BDBDBD00ADADAD00949494008484
      84007B7B7B006B6B6B005A5A5A00BDBDBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFE7E700F7F7F700E7CECE00DEADAD00EFBDBD00EFBDBD00E7B5
      B500DEADAD00DEADAD00DEADAD00DEA5A500D6A5A500DEBDBD00A55229009C39
      0000BD521000CE732100D67B2900D67B2900CE731800CE630000CE6B0800D694
      5A0000000000FFCE9400EF8C10000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C00000000000000000000A5A5A500F7F7F700F7F7
      F700F7F7F700F7F7F700F7F7F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B5B5B5008C8C8C008C8C8C00FFFFFF00E7E7E7007B7B
      7B008C8C8C00949494009494940094949400949494009C9C9C009C9C9C009C9C
      9C009C9C9C00A5A5A5007B7B7B00000000000000000000000000000000000000
      0000000000000000000000000000E7E7E7009C9C9C00F7F7F700EFEFEF00E7E7
      E700DEDEDE00D6D6D600CECECE00CECECE00BDBDBD00ADADAD009C9C9C008C8C
      8C007B7B7B0073737300636363005A5A5A000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFEFEF00FFDEDE00FFDEDE00F7D6D600F7C6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE9C9C00E7C6C600C694
      7B00B5633900AD4A1800AD4A1000B55A1800C6733900CE946B00CEB5AD009C7B
      7B000000000000000000000000000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C00000000000000000000A5A5A500FFFFFF00F7F7
      F700F7F7F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00F7F7F700EFEFEF009C9C9C007373730084848400EFEFEF00E7E7E7007B7B
      7B007B7B7B007B7B7B008C8C8C00949494009494940094949400949494009C9C
      9C009C9C9C009C9C9C0073737300000000000000000000000000000000000000
      0000000000000000000000000000A5A5A500EFEFEF00EFEFEF00E7E7E700DEDE
      DE00D6D6D600D6D6D600CECECE00CECECE00BDBDBD00ADADAD00A5A5A5009494
      9400848484007B7B7B006B6B6B00636363006B6B6B0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7D6D600FFD6D600FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C6949400CEA5
      A500D6BDBD00DEC6C600D6C6C600CEB5B500BD9C9C009C7B7B007B4242007B4A
      4A000000000000000000000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C00000000000000000000A5A5A500FFFFFF00F7F7
      F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7
      F700EFEFEF00FFFFFF00ADADAD00848484008C8C8C00FFFFFF00EFEFEF007B7B
      7B008C8C8C008C8C8C00848484007B7B7B008484840094949400949494009C9C
      9C009C9C9C009C9C9C007B7B7B00000000000000000000000000000000000000
      00000000000000000000B5B5B500DEDEDE00F7F7F700E7E7E700E7E7E700DEDE
      DE00D6D6D600CECECE00CECECE00CECECE00C6C6C600B5B5B500A5A5A5009494
      94008C8C8C007B7B7B00737373006B6B6B00636363007B7B7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7AD
      AD00DEA5A500D6A5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A00733939007342
      42000000000000000000000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C00000000000000000000A5A5A500FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7
      E700FFFFFF00FFFFFF00B5B5B500848484008C8C8C00FFFFFF00F7F7F700CECE
      CE00ADADAD00848484008C8C8C008C8C8C008C8C8C0084848400848484008C8C
      8C009C9C9C009C9C9C007B7B7B00000000000000000000000000000000000000
      000000000000C6C6C600CECECE00FFFFFF00EFEFEF00E7E7E700E7E7E700DEDE
      DE00D6D6D600CECECE00CECECE00CECECE00BDBDBD00ADADAD00A5A5A5009494
      94008C8C8C008484840073737300737373006B6B6B005A5A5A009C9C9C000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFDEDE00FFDEDE00FFD6D600F7CECE00F7D6D600F7D6D600F7D6
      D600F7CECE00F7C6C600EFBDBD00E7B5B500E7ADAD00DEA5A500D69C9C00CE9C
      9C00C68C8C00B5848400AD7373009C6363008C5A5A007B4A4A00733939007342
      42000000000000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00FFFF
      FF00FFFFFF00FFFFFF00ADADAD00A5A5A500A5A5A500EFEFEF00ADADAD009494
      9400B5B5B500D6D6D600C6C6C600A5A5A5008C8C8C008C8C8C00949494009494
      940084848400848484007B7B7B00000000000000000000000000000000000000
      0000E7E7E700BDBDBD00FFFFFF00F7F7F700E7E7E700DEDEDE00CECECE00C6C6
      C600BDBDBD00BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600C6C6C600BDBD
      BD00B5B5B5009C9C9C007B7B7B006B6B6B0063636300636363005A5A5A00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFDEDE00FFEFEF00FFFFFF00EFDEDE00DEBDBD00D6ADAD00CE9C
      9C00C68C8C00BD8C8C00BD8C8C00BD848400B57B7B00AD7B7B00AD737300A573
      7300A5737300A56B6B00A56B6B009C6B6B00A56B6B0084525200733939006B39
      39000000000000000000000000000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00FFFF
      FF00FFFFFF00F7F7F700ADADAD00ADADAD00BDBDBD009C9C9C00BDBDBD00FFFF
      FF00D6D6D600A5A5A5009C9C9C00BDBDBD00CECECE00B5B5B5009C9C9C008C8C
      8C0094949400949494007B7B7B00000000000000000000000000000000000000
      0000BDBDBD00DEDEDE00BDBDBD00ADADAD009C9C9C0094949400949494009C9C
      9C00ADADAD00B5B5B500BDBDBD00CECECE00D6D6D600DEDEDE00EFEFEF00F7F7
      F700F7F7F700FFFFFF00F7F7F700DEDEDE00B5B5B500848484005A5A5A005252
      5200000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFFFFF00F7DEDE00E7BDBD00EFC6C600F7C6C600EFBDBD00E7B5
      B500DEADAD00DEADAD00DEADAD00DEA5A500D69C9C00CE9C9C00C6949400BD8C
      8C00B5848400B57B7B00A573730094636300844A4A0084525200946363006B39
      39000000000000000000000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E700FFFFFF00FFFF
      FF00FFFFFF00C6CEC6008CF79C00ADD6B5009C9CA500EFEFEF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7F7F700C6C6C600A5A5A500ADADAD00C6C6C600C6C6
      C600B5B5B5009C9C9C007B7B7B0000000000000000000000000000000000C6C6
      C600B5B5B5009C9C9C00848484007B7B7B008C8C8C00949494009C9C9C00A5A5
      A500ADADAD00B5B5B500C6C6C600CECECE00D6D6D600DEDEDE00E7E7E700EFEF
      EF00F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F700D6D6D6008C8C
      8C00636363000000000000000000000000000000000000000000000000000000
      0000F7D6D600FFD6D600FFDEDE00FFDEDE00F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A00734242007B52
      52000000000000000000000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0084AD8C0073DE9400ADB5AD00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00BDBDBD00A5A5
      A500D6D6D600A5A5A500ADADAD00000000000000000000000000CECECE00A5A5
      A50073737300737373007B7B7B00848484008C8C8C00949494009C9C9C00A5A5
      A500ADADAD00BDBDBD00C6C6C600CECECE00CECECE00DEDEDE00E7E7E700EFEF
      EF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700F7F7F700F7F7F700F7F7
      F700B5B5B5008484840000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A0073393900734A
      4A000000000000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7F7F700E7E7E700FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00CECECE00C6BDBD00BDB5BD00E7D6C600FFF7DE00FFF7E700FFF7EF00FFFF
      F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0094949400B5B5B500000000000000000000000000DEDEDE00A5A5A5006B6B
      6B00737373007B7B7B00848484008C8C8C00949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00DEDEDE00E7E7E700E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00F7F7F700F7F7F700EFEFEF00EFEF
      EF00F7F7F700A5A5A500A5A5A500000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A0073424200734A
      4A000000000000000000000000000000000000000000FF9C00003963FF00396B
      FF003963FF00295AFF002152FF00396BFF003963FF00295AFF002152FF00396B
      FF003963FF00295AFF002152FF00396BFF003963FF00295AFF002152FF00396B
      FF003963FF00295AFF002152FF00396BFF003963FF00295AFF002152FF00396B
      FF003963FF00295AFF00FF9C00000000000000000000ADADAD00FFFFFF00EFEF
      EF00E7E7E700E7E7E700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDE
      DE00C6C6C600C6C6C600C6BDB500FFEFBD00FFEFC600FFEFCE00FFEFD600FFF7
      DE00FFF7E700FFF7EF00FFFFF700FFFFFF00FFFFFF00FFFFFF00CECECE009494
      9400D6D6D60000000000000000000000000000000000CECECE00737373007373
      73007B7B7B0084848400848484008C8C8C00949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700EFEFEF00EFEF
      EF00EFEFEF00EFEFEF006B6B6B00000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00DEAD
      AD00DEA5A500D6A5A500DEA5A500D6A5A500CE9C9C00C6949400BD8C8C00BD84
      8400B57B7B00AD7B7B00A5737300946363008C5A5A007B4A4A0073424200734A
      4A000000000000000000000000000000000000000000FF9C0000FF9C0800FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C00000000000000000000ADADAD00EFEFEF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDE00CECE
      CE00CECECE00C6C6CE00BDAD8C00D6BD9400E7CEA500F7DEAD00FFE7B500FFEF
      BD00FFEFCE00FFF7D600FFEFD600DED6C600B5B5AD008C8C8C00BDBDBD000000
      00000000000000000000000000000000000000000000CECECE007B7B7B007373
      73007B7B7B00848484008C8C8C0094949400949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700F7F7F700EFEF
      EF00EFEFEF00EFEFEF0073737300000000000000000000000000000000000000
      0000FFCECE00FFDEDE00FFEFEF00FFEFEF00FFEFEF00FFEFEF00FFE7E700FFE7
      E700FFDEDE00FFDEDE00FFD6D600F7D6D600F7CECE00EFC6C600E7BDBD00E7AD
      AD00D6A5A500C6949400B5848400A573730094636300845252006B3939007B4A
      4A000000000000000000000000000000000000000000FF9C0000FFB55200F78C
      0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C
      0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C
      0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C
      0000F78C0000FF940000FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7F7F700EFEFEF00DEDEDE00DEDEDE00D6D6D600D6D6
      D600C6C6C6007B7B7B0073736B00848473009C8C7B00A59C8400AD9C8C00ADA5
      8C00A5A5940094948C00848C8C00ADADAD00D6D6D60000000000000000000000
      00000000000000000000000000000000000000000000F7F7F700BDBDBD007B7B
      7B007B7B7B00848484008C8C8C00949494009C9C9C00A5A5A500A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700F7F7F700FFFFFF00FFFFFF00F7F7F700F7F7F700F7F7
      F700FFFFFF008C8C8C00BDBDBD00000000000000000000000000000000000000
      0000FFCECE00FFFFFF00FFEFEF00FFD6D600F7C6C600F7BDBD00F7BDBD00F7BD
      BD00EFBDBD00EFB5B500EFB5B500E7B5B500E7B5B500E7B5B500E7ADAD00DEAD
      AD00DEADAD00DEADAD00DEADAD00DEA5A500CE9C9C00B58484009C6363007B4A
      4A000000000000000000000000000000000000000000FF9C0000FFC67300EF84
      0000EF840000EF840000EF840000EF840000EF840000EF840000EF840000EF84
      0000EF840000EF840000EF840000EF840000EF840000EF840000EF840000EF84
      0000EF840000EF840000EF840000EF840000EF840000EF840000EF840000EF84
      0000EF840000F7940000FF9C00000000000000000000B5B5B500DEDEDE00E7E7
      E700EFEFEF00EFEFEF00EFEFEF00EFEFEF00E7E7E700E7E7E700DEDEDE00CECE
      CE00BDBDBD00A5A5A5008C8C8C007B7B7B0063636B006B6B6B00ADADAD009494
      9400ADADAD00D6D6DE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F7F7F700C6C6
      C60094949400848484008C8C8C00949494009C9C9C00A5A5A500ADADAD00ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7
      E7007B7B7B00B5B5B50000000000000000000000000000000000000000000000
      0000FFEFEF00FFD6D600FFC6C600FFC6C600FFC6C600F7C6C600F7C6C600F7BD
      BD00EFBDBD00EFBDBD00EFBDBD00EFB5B500E7B5B500E7B5B500E7B5B500E7AD
      AD00E7ADAD00DEADAD00DEADAD00DEADAD00DEADAD00DEADAD008C525200A584
      84000000000000000000000000000000000000000000FFB53900FFCE9C00FFCE
      9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE
      9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE
      9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE
      9C00FFC67300FFAD3900FFB53900000000000000000000000000DEDEDE00D6D6
      D600C6C6C600B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDE
      DE00E7E7E700E7E7E700DEDEDE00DEDEDE00D6D6D600D6D6D600CECECE009C9C
      9C00DEDEDE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFEFEF00CECECE00ADADAD009C9C9C009C9C9C00A5A5A500ADADAD00B5B5
      B500B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00D6D6D600949494008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFDEDE00F7C6C600F7BDBD00F7BDBD00F7BDBD00F7BD
      BD00F7BDBD00F7BDBD00EFBDBD00EFBDBD00EFBDBD00EFB5B500E7B5B500E7AD
      AD00DEADAD00D69C9C00C6949400BD848400A5737300A5737300CEB5B5000000
      0000000000000000000000000000000000000000000000000000FFB53900FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FFB5390000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E7E7E700D6D6D600CECECE00BDBD
      BD00ADADAD00ADADAD00B5B5B500BDBDBD00B5B5B500A5A5A5009C9C9C00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EFEFEF00CECECE00BDBDBD00B5B5B500B5B5B500B5B5
      B500BDBDBD00C6C6C600CECECE00D6D6D600D6D6D600DEDEDE00DEDEDE00DEDE
      DE00D6D6D600CECECE00B5B5B5009494940084848400B5B5B500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7DEDE00EFD6D600EFC6
      C600E7BDBD00DEB5B500DEADAD00D6ADAD00CEA5A500CE9C9C00CE9C9C00C69C
      9C00C6A5A500CEADAD00D6BDBD00DECECE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E7E7E700D6D6D600DEDEDE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E7E7E700D6D6D600CECE
      CE00BDBDBD00B5B5B500ADADAD00A5A5A5009C9C9C009C9C9C009C9C9C00A5A5
      A500ADADAD00BDBDBD00CECECE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000C00000000100010000000000000C00000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000010000008FF0000FFFFFFFFFF
      0000000000000000E0000007F000000F0000000000000000C0000003F000000F
      0000000000000000C0000003F000000F0000000000000000C0000003F000000F
      0000000000000000C0000003F00000010000000000000000C0000003F0000001
      0000000000000000E0000007F00000010000000000000000E0036007F0000001
      0000000000000000F00C100FF00000010000000000000000F830101FF000000F
      0000000000000000FF4E207FF000000F0000000000000000FFD003FFF000000F
      0000000000000000FFB00FFFF000000F0000000000200000FF300FFFF000000F
      0000000000200000FF6007FFF000000F0000000000000000FF6007FFF000000F
      0000000002000000FF4003FFF000000F0000000000000000FE00017FF000000F
      0000000000000000FC00003FF000000F0000000000000000FC00003FF000000F
      0000000000000000FC00003FF000000F0000000000000000FC40023FF000000F
      0000000000000000FC40023FF000001F0000000000000000FE40027FF000003F
      0000000000000000FF4002FFF000007F0000000000000000FF4002FFF00000FF
      0000000000000000FF2005FFF00001FF0000000000000000FFB009FFF00003FF
      0000000000000000FFC813FFF00007FF0000000000000000FFF38FFFF0000FFF
      0000000000000000FFFC3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFC0000007FFFFFFFFF000000FF0FFF9FF80000007FFFFE7FFF000000F
      E03FF07F80000007FFFFE7FFF000000FE01FE01F80000007FFFF87FCF000000F
      C007C00F80000007FFFF87FCF0000001C003800780000007FFFF81F3F0000001
      C001000780000007FFFF81F3F0000001E000000380000007FFFFE1C3F0000001
      E000000380000007C000000FF0000001E000000780000007C000000FF000000F
      E000000F80000007CFFFF83FF000000FF800003F80000007CFFFF83FF000000F
      FC00007F80000007CC61980FF000000FFF0000FF80000007CC61980FF000000F
      FF8001FF80000007CFFFE1C0F000000FFFC001FF80000007CFFFE1C0F000000F
      FF8000FF80000007C0000030F000000FFF80007F80000007C0000030F000000F
      FF00003F80000007F000003FF000000FFF00003F80000007F000003FF000000F
      FE00001F80000007F000003FF000000FFE00800F80000007F000003FF000000F
      FE00C00F80000007F000003FF000001FFC01E00780000007F000003FF000003F
      FC03F00380000007F000003FF000007FFC03F80380000007F318613FF00000FF
      FE07FC0380000007F318613FF00001FFFF07FE0F80000007F000003FF00003FF
      FFEFFF3F80000007F000003FF00007FFFFFFFFFFE0000007FFFFFFFFF0000FFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE0FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFE01FFFFFFFFFFFFFEFFFFFFFFFFFFFFFE007FFFFE007FF
      FFC7FFFFFFFFFFFFFFC000FFFFE007FFFF83FFFFFFFFFFFFFFC0003FFFE007FF
      FF03FFFFFFFFFFFFFF80001FFFE007FFFE01FFFFFFFFFFFFFF800003FFE007FF
      FC00FFFFFFFFFFFFFF000000FFE007FFF8007FFFFFC007FFFF000000FFE007FF
      F0003FFFFFDFF7FFFE000000FFE007FFE0001FFFFFD077FFFE000000FFE007FF
      C0000FFFFFD017FFFC000000C0000003FC00FFFFFFD017FFFC000000C0000003
      FC00FFFFFFD017FFF8000000C0000003FC00FFFFFFD017FFF0000000C0000003
      FC00FC1FFFD017FFF0000000C0000003FC00FC1FFFD017FFE0000001C0000003
      FC00FC1FFFD017FFE0000003C0000003FC00FC1FFFDC37FFC0000007C0000003
      FC00C001FFDC37FFC000000FC0000003FC00C001FFC007FF8000001FC0000003
      FC00C001FFFC3FFF8000003FFFE007FFFC00C001FFFC3FFF0000007FFFE007FF
      FC00C001FFFC3FFF000000FFFFE007FFFC00FC1FFFFFFFFF000001FFFFE007FF
      FC00FC1FFFFFFFFF800003FFFFE007FFFC00FC1FFFFFFFFFF00007FFFFE007FF
      FC00FC1FFFFFFFFFFC0007FFFFE007FFFC00FFFFFFFFFFFFFF800FFFFFE007FF
      FC00FFFFFFFFFFFFFFF00FFFFFE007FFFFFFFFFFFFFFFFFFFFFC1FFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      F0000007FFF80001F000000FFFFFFFFFF0000003FFF80001F000000FFC00FFFF
      F0000003FFF80001F000000FFC00FFFFF0000003FFF80001F000000FFC00FFFF
      F0000003FFF80001F000000FFC00FFFFF000000FFFF80001F000000FFC00FFFF
      F000000FFFF80001F000000FFC00FFFFF000000F80000001F000000FFC00C001
      F000000F80000001F000000FFC00C001F000000F80000001F000000FFC00C001
      F000000F80000001F000000FFC00C001F000000F80000001F000000FFC00C001
      F000000F80000001F000000FFC00FFFFF000000F80000001F000000FFC00FFFF
      F000000F80000001F000000FFC00FFFFF000000F80000001F000000FFC00FFFF
      F000000F80000003F000000FFC00FFFFF000000F80000003F000000FFC00FFFF
      F000000F8000001FF000000FFC00FFFFF000000F8000003FF000000FC00007FF
      F000000F8000007FF000000FE0000FFFF000000F800000FFF000000FF0001FFF
      F000001F800001FFF000001FF0003FFFF000003F80007FFFF000003FF8007FFF
      F000007F8000FFFFF000007FFC00FFFFF00000FF8001FFFFF00000FFFE01FFFF
      F00001FF8003FFFFF00001FFFF03FFFFF00003FF8007FFFFF00003FFFF87FFFF
      F00007FF800FFFFFF00007FFFFCFFFFFF0000FFF801FFFFFF0000FFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      CFFE1FFFFFFFE03FFFFFFFFFFFFFFFFF83800FFFFFC0001FFFFFFFFFFFFFDFFF
      81000FFFFE00000F80000001FFF003FF80000FFFFC00001F80000001FFE000FF
      C0000FFFF800001F80000001FF80003FE0000FFFF000000F80000001FE00000F
      F0100FFFF000000180000001F8000003F0000FFFF000000180000001E0000001
      F0000FFFF00000018000000180000001E0000FFFF00000018000000180000001
      E18007FFF00000018000000180000001E18003FFF00000018000000180000001
      F38001FFF00000018000000180000001FF0000FFF00000098000000180000001
      FE0000FFF000000F8000000180000001FE00007FF000000F8000000180000001
      FC00003FF000000F8000000180000001F800001FF000000F8000000180000001
      F000000FF000000F8000000180000001F000000FF000000F8000000180000001
      E0000007F000000F8000000180000001C0000003F000000F8000000180000003
      80000001F000000F800000018000000780000001F000000F800000018000001F
      80000001F000000F800000018000007F80000001F000000F80000001800003FF
      C0000003F000000F80000001C00007FFF000000FFC00001FC0000003FF000FFF
      FC00003FFF8000FFFFFFFFFFFFFC7FFFFF8001FFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object dsRequest: TDataSource
    DataSet = datRequest
    Left = 432
    Top = 112
  end
  object dsRequestBy: TDataSource
    DataSet = qryRequestBy
    Left = 298
    Top = 111
  end
  object JvOpenDialog1: TJvOpenDialog
    Filter = 'All Files|*.*'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Height = 447
    Width = 563
    Left = 583
    Top = 232
  end
  object tRefresh: TTimer
    Interval = 30000
    OnTimer = tRefreshTimer
    Left = 437
    Top = 232
  end
  object dsRating: TDataSource
    Left = 330
    Top = 111
  end
  object alRequest: TActionList
    Images = imgList
    OnUpdate = alRequestUpdate
    Left = 364
    Top = 232
    object acSaveRequest: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveRequestExecute
    end
    object acCancelRequest: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelRequestExecute
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 510
    Top = 232
  end
  object dsToday: TDataSource
    DataSet = qryTodays
    Left = 524
    Top = 112
  end
  object conITAssets: TFDConnection
    Params.Strings = (
      'Database=IT Assets'
      'Server=PCT-SQLPROD'
      'OSAuthent=Yes'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'DriverID=MSSQL')
    LoginPrompt = False
    Left = 112
    Top = 64
  end
  object qryRequested: TFDQuery
    Connection = conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @USERID VARCHAR(10) = :UserID'
      'SELECT '
      #9' H.ID'
      #9',H.RequestedBy'
      #9',H.RequestedDate'
      #9',H.Description'
      #9',H.Rating'
      #9',H.LinkToFiles'
      #9',H.AssignedTo'
      #9',I.IssueType'
      #9', (SELECT ISNULL(UserID,'#39#39')+'#39'; '#39' '
      '           FROM IssueTypeAssignments TC '
      '           WHERE TC.IssueTypeID = H.IssueTypeID '
      '           GROUP BY ISNULL(UserID,'#39#39') '
      '             FOR XML PATH('#39#39')) AS UserIDs'
      'FROM HelpDesk H'
      #9'LEFT OUTER JOIN IssueTypes I ON I.ID = H.IssueTypeID'
      #9'LEFT OUTER JOIN gasBinder.dbo.Users U ON U.UserID = @USERID'
      
        'WHERE LEN(ISNULL(H.AssignedTo,'#39#39')) = 0 OR (H.AssignedTo = U.Full' +
        'Name AND H.CloseDate IS NULL)'
      'ORDER BY H.RequestedDate DESC')
    Left = 32
    Top = 184
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object datAssigned: TFDQuery
    Connection = conITAssets
    SQL.Strings = (
      'SELECT '
      #9' ID'
      #9',RequestedBy'
      #9',RequestedDate'
      #9',Description'
      #9',Rating'
      #9',Stage'
      #9',LinkToFiles'
      #9',AssignedTo'
      #9',AssignedBy'
      #9',AssignedDate'
      'FROM HelpDesk '
      'WHERE ID = :ID')
    Left = 112
    Top = 136
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryAssignedTo: TFDQuery
    Connection = conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID, FullName '
      'FROM gasBinder.dbo.Users '
      'WHERE Status = '#39'ENABLED'#39' '
      #9'AND AllowHelpdesk = 1 '
      'ORDER BY FullName'
      '')
    Left = 168
    Top = 136
  end
  object qryToBeAcknowledged: TFDQuery
    Connection = conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @USERID VARCHAR(20) = :UserID'
      'SELECT U.UserID, COUNT(*) ToBeAcknowledged'
      'FROM HelpDesk HD'
      #9'INNER JOIN gasBinder.dbo.Users U ON U.FullName = HD.AssignedTo'
      'WHERE U.UserID = @USERID '
      #9'AND HD.AssignedDate >= '#39'09/11/2019'#39
      #9'AND HD.AssignedAcknowledged = 0'
      'GROUP BY U.UserID')
    Left = 256
    Top = 80
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryRequestBy: TFDQuery
    Connection = conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID, FullName '
      'FROM gasBinder.dbo.Users '
      'WHERE Status = '#39'ENABLED'#39' '
      'ORDER BY FullName'
      '')
    Left = 296
    Top = 80
  end
  object datRequest: TFDQuery
    OnNewRecord = datRequestNewRecord
    Connection = conITAssets
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',Description'
      #9',RequestedBy'
      #9',RequestedDate'
      #9',Stage'
      #9',Rating'
      #9',LoggedInBy'
      'FROM HelpDesk'
      'WHERE ID = :ID')
    Left = 432
    Top = 80
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryTodays: TFDQuery
    Connection = conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' ID'
      #9',RequestedBy'
      
        #9',CAST(CONVERT(VARCHAR(10),RequestedDate, 120) AS DATETIME) AS R' +
        'equestedDate '
      #9',Description'
      #9',Rating'
      #9',AssignedTo'
      #9',AssignedBy'
      #9',ClosedBy'
      'FROM HelpDesk '
      
        'WHERE CONVERT(VARCHAR(10),RequestedDate ,120) BETWEEN CONVERT(VA' +
        'RCHAR(10),DATEADD(DD,-(DAY(GETDATE())),GETDATE()),120) AND (CONV' +
        'ERT(VARCHAR(10),DATEADD(DD,-(DAY(DATEADD(MM,1,GETDATE()))),DATEA' +
        'DD(MM,1,GETDATE())),120))'
      'ORDER BY RequestedDate DESC')
    Left = 520
    Top = 80
  end
  object qryRating: TFDQuery
    Connection = conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT Rating'
      'FROM Helpdesk'
      'ORDER BY Rating')
    Left = 328
    Top = 80
  end
end
