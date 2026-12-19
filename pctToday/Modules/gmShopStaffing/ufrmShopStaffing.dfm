object frmShopStaffing: TfrmShopStaffing
  Left = 0
  Top = 0
  Caption = 'Shop Staffing and Workload'
  ClientHeight = 777
  ClientWidth = 1811
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = mmEmployee
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1811
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object Label1: TLabel
      Left = 281
      Top = 5
      Width = 120
      Height = 15
      Caption = 'Total Workload Bodies:'
    end
    object Label2: TLabel
      Left = 273
      Top = 22
      Width = 128
      Height = 15
      Caption = 'Current Scheduled Staff:'
    end
    object lbTotalWorkload: TLabel
      Left = 410
      Top = 5
      Width = 6
      Height = 15
      Caption = '0'
    end
    object lbTotalAvailable: TLabel
      Left = 410
      Top = 22
      Width = 6
      Height = 15
      Caption = '0'
    end
    object Label3: TLabel
      Left = 124
      Top = 14
      Width = 27
      Height = 15
      Caption = 'Date:'
    end
    object lbAdjustedTeamMembers: TLabel
      Left = 410
      Top = 5
      Width = 6
      Height = 15
      Caption = '0'
    end
    object dtSchedule: TcxDateEdit
      Left = 157
      Top = 11
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = dtSchedulePropertiesCloseUp
      Properties.OnInitPopup = dtSchedulePropertiesInitPopup
      TabOrder = 0
      Width = 92
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmShopStaffing.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnRefresh: TToolButton
        Left = 8
        Top = 0
        ImageIndex = 0
      end
      object ToolButton1: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 55
        Top = 0
        ImageIndex = 1
        OnClick = btnPrintClick
      end
    end
    object btnCallIn: TButton
      Left = 1584
      Top = 8
      Width = 225
      Height = 25
      Caption = 'Call In'
      Enabled = False
      TabOrder = 2
      OnClick = btnCallInClick
    end
    object btnSkills: TButton
      Left = 914
      Top = 8
      Width = 137
      Height = 25
      Caption = 'Employee Skills Matrix'
      TabOrder = 3
      OnClick = btnSkillsClick
    end
    object cxImage1: TcxImage
      Left = 466
      Top = 2
      TabStop = False
      AutoSize = True
      Enabled = False
      Picture.Data = {
        0D546478536D617274496D61676589504E470D0A1A0A0000000D494844520000
        01B6000000200803000000499FADA8000000017352474200AECE1CE900000004
        67414D410000B18F0BFC6105000000E7504C5445F0F0F0FF0000FF00FF00FF00
        FFFF00E3E3E3FFA5003A0000000000DB0000900000000090DB00FF003A0000B6
        00009000DB90003A9000FFB600903A00B6FF00E3C380330000003380C3E3E3E3
        A25B3380C3660000002500DBA500DB5D003A5D00FF8E00667600B60000DB003A
        3A00DBB6660066B600909000005BA25BA2E3B64200FF7600004200FFDB000066
        00A25B00908E00902500662500FF0090000066B6009000003A66003A0000B600
        DB00DBFF0000005B5B5B00FF00B69000FFFF00DB90DB0000003380C3E3FF0066
        B600FFE3E3C3803300C380333380A23A3A00333333E3E3A25B0000C83CC62400
        0000097048597300000EC300000EC301C76FA864000003F7494441546843EDD7
        697714451886E184C4746599619325044304A24874300462028880B2EAFFFF3D
        BECB9D9AAE99513A6FF1C5635D8733D3D3491E3CDE76A75D6A9AA6699AA6699A
        A669FE03966BB0A12ED460C3ADD46043ACD660437D55830DB356838D8C00316C
        2802C4B0E10810C38620400C1B8A00316C1802C4B0911120860D458018361C01
        62D810048861431120860D43801836320214BA24D637F455DE97D7E5B5E34B25
        36140132FFE9CD2D3EFE3B361C015646B630E29318A78B7347B3D81004C82EC9
        D8653FBC922ECB1F3DBA9ABEB633B3D8500470D7AECBCA8D9B7CCAB6D3AD9903
        B0610850D8B9FD8DBEEDCAEA1D3DD8EBD2B7FA3E878D8C00854E5AA5B42CBDB4
        D6DDB4B36C1FE7B1A108D0732FDDE7E8B3D870041017CB3A55D9F6D377ABABDF
        FB714DB61B37B7D3033E99EDF4436DB687D2EA20FD2847D2CFF2CD6123234041
        B375399B1E49BB0DFB52890D45809E2F9E6D08360401F05337E148D465BB76BD
        C8F648B265A16C7B9D167B987E5E5B3BBCFDD8AFBF596C640428D8D526C52CDB
        BA5E6C149CC58622408F653B921BEEE696BE3E79DA1D77E9F897944EF8862936
        1C0184663BD53BA5BE8CF41A1B27B975F68FE47BC4981FF8E76C97F462D37AF2
        43CF8A6C57D2A89373FA698A0D4500E757DB2DBD576ABF949EBF90BFFE413E15
        CAB66B37C65DB9CEF6BA3BBB5A6F1E1B19010AF6BB4DDE7BD92CE31C3614017A
        34DBAF3B2752EEE4A83B7E29EF9B5BF7D2C96F1B723C830D470041B6533DB652
        1A4BCE8E8BA395C9806CFBE91547DEACC8F68CA8536C280238FBDD66179B957A
        FDC6AF36AF25AF15D90E249B34D3B705D8C80850D0AB4D15579BC59BC1862240
        8F66FB5DFF0348924D9E4D249F9DBB7BCE6CFA50A2979B679BE8D9E99126937A
        FEFD820D4100D8AF36A197DB6CB6895C8BF6698A0D4500A7579BBF27CDA61FCE
        B2D9A98A6CFA7AA8FFB616DE25D9C8085028B2F9D348F0779BDD28F55659976D
        42A9783632ED9F35ABCBF6C80215D9FC54289B3F8DC8EFB6BD4E3E1E2EBC4BB2
        9111A05066B3620BEF919FCF76D43DF9E3C2D1CBDA6CA3745AC49A1EE9B78C06
        649340FA247935BD9244B5D9DEBE7BFDE6FD59B6F796ED839F0A65B3A711BF47
        CA0DD25EE6B09111A0506693B7C0FFB7F51E498EABB38DE541627136B910E54B
        03B24921BB3DA68F5FE06ADB4EE9D359B63FFFB247123F75EE6CF20F65A9ECCD
        2EB483857749363202C4B0A10810C38623C070436E92E7C48622400C1B860031
        6C64048861431120860D4780E1ECA1056C0802C4B0A10810C38621400C1B1901
        62D850048861C3116020B9BDF4AAB56C43B0A10810C38623400C1B8200316C28
        02C4B0610810C34646801836140162D870048861431020860D458018360C0162
        D8689AA6699AA6699AE6FF6469E96F8A889A7A56C34D930000000049454E44AE
        426082}
      TabOrder = 4
    end
    object cxLabel1: TcxLabel
      Left = 472
      Top = 9
      AutoSize = False
      Caption = 'PTO'
      ParentColor = False
      ParentFont = False
      Style.Color = clRed
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Visible = False
      Height = 21
      Width = 65
      AnchorX = 505
    end
    object cxLabel2: TcxLabel
      Left = 544
      Top = 9
      AutoSize = False
      Caption = 'Term'
      ParentColor = False
      ParentFont = False
      Style.Color = clFuchsia
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      Visible = False
      Height = 21
      Width = 65
      AnchorX = 577
    end
    object cxLabel3: TcxLabel
      Left = 618
      Top = 9
      AutoSize = False
      Caption = 'Training'
      ParentColor = False
      ParentFont = False
      Style.Color = clLime
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Visible = False
      Height = 21
      Width = 65
      AnchorX = 651
    end
    object cxLabel4: TcxLabel
      Left = 689
      Top = 9
      AutoSize = False
      Caption = 'Call In'
      ParentColor = False
      ParentFont = False
      Style.Color = clYellow
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Visible = False
      Height = 21
      Width = 65
      AnchorX = 722
    end
    object cxLabel5: TcxLabel
      Left = 761
      Top = 9
      AutoSize = False
      Caption = 'Partial'
      ParentColor = False
      ParentFont = False
      Style.Color = cl3DLight
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Visible = False
      Height = 21
      Width = 65
      AnchorX = 794
    end
    object cxLabel6: TcxLabel
      Left = 834
      Top = 9
      AutoSize = False
      Caption = 'LOA'
      ParentColor = False
      ParentFont = False
      Style.Color = clOrange
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Visible = False
      Height = 21
      Width = 65
      AnchorX = 867
    end
    object btnCancelTimeOff: TButton
      Left = 1081
      Top = 8
      Width = 225
      Height = 25
      Caption = 'Cancel Time Off'
      Enabled = False
      TabOrder = 11
      OnClick = btnCancelTimeOffClick
    end
    object btnPartial: TButton
      Left = 1332
      Top = 8
      Width = 225
      Height = 25
      Caption = 'Partial'
      Enabled = False
      TabOrder = 12
      OnClick = btnPartialClick
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 1811
    Height = 736
    Align = alClient
    TabOrder = 0
    object pnlSchedule: TPanel
      Left = 1
      Top = 1
      Width = 1809
      Height = 560
      Align = alTop
      TabOrder = 1
      object grdSchedule: TcxGrid
        Left = 1
        Top = 1
        Width = 1807
        Height = 558
        Align = alClient
        TabOrder = 0
        LookAndFeel.NativeStyle = True
        LookAndFeel.ScrollbarMode = sbmClassic
        object tvSchedule: TcxGridDBBandedTableView
          DragMode = dmAutomatic
          OnDragDrop = tvScheduleDragDrop
          OnDragOver = tvScheduleDragOver
          OnMouseDown = tvScheduleMouseDown
          OnStartDrag = tvScheduleStartDrag
          OnCellClick = tvScheduleCellClick
          DataController.DataSource = dsReport
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept01
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept02
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept03
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept04
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept05
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept06
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept07
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept08
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept09
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept10
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept11
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept12
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept13
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept14
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept15
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvScheduleDept16
            end>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.BandMoving = False
          OptionsCustomize.ColumnVertSizing = False
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.HideSelection = True
          OptionsSelection.InvertSelect = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.BandHeaderLineCount = 2
          Styles.Content = dmShopStaffing.styContent
          Styles.ContentOdd = dmShopStaffing.styOdd
          Styles.Header = dmShopStaffing.styBold
          Styles.BandHeader = dmShopStaffing.styBold
          Bands = <
            item
              Caption = 'Engineering'
              Width = 125
            end
            item
              Caption = 'Milling'
              Width = 220
            end
            item
              Caption = 'Face Frame'
              Width = 125
            end
            item
              Caption = 'Nailing'
              Width = 125
            end
            item
              Caption = 'Sanding'
              Width = 125
            end
            item
              Caption = 'Door'
              Width = 125
            end
            item
              Caption = 'Finishing'
              Width = 220
            end
            item
              Caption = 'Custom'
              Width = 125
            end
            item
              Caption = 'Final Assembly'
              Width = 220
            end
            item
              Caption = 'Storage'
              Width = 220
            end
            item
              Caption = 'Work Order'
              Width = 125
            end
            item
              Caption = 'Molding'
              Width = 125
            end>
          OnCustomDrawBandHeader = tvScheduleCustomDrawBandHeader
          object tvScheduleID: TcxGridDBBandedColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Position.BandIndex = -1
            Position.ColIndex = -1
            Position.RowIndex = -1
          end
          object tvScheduleDept01: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept01'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvScheduleEmpID01: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID01'
            Visible = False
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvScheduleDept02: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept02'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvScheduleEmpID02: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID02'
            Visible = False
            Width = 55
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object tvScheduleDept03: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept03'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvScheduleEmpID03: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID03'
            Visible = False
            Width = 55
            Position.BandIndex = 1
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object tvScheduleDept04: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept04'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 2
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvScheduleEmpID04: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID04'
            Visible = False
            Width = 55
            Position.BandIndex = 2
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvScheduleDept05: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept05'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 3
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvScheduleEmpID05: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID05'
            Visible = False
            Width = 55
            Position.BandIndex = 3
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvScheduleDept06: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept06'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 4
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvScheduleEmpID06: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID06'
            Visible = False
            Width = 55
            Position.BandIndex = 4
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvScheduleDept07: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept07'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 5
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvScheduleEmpID07: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID07'
            Visible = False
            Width = 55
            Position.BandIndex = 5
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvScheduleDept08: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept08'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 6
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvScheduleEmpID08: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID08'
            Visible = False
            Width = 55
            Position.BandIndex = 6
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object tvScheduleDept09: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept09'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 6
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvScheduleEmpID09: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID09'
            Visible = False
            Width = 55
            Position.BandIndex = 6
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object tvScheduleDept10: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept10'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 7
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvScheduleEmpID10: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID10'
            Visible = False
            Width = 55
            Position.BandIndex = 7
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvScheduleDept11: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept11'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 8
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvScheduleEmpID11: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID11'
            Visible = False
            Width = 55
            Position.BandIndex = 8
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object tvScheduleDept12: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept12'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 8
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvScheduleEmpID12: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID12'
            Visible = False
            Width = 55
            Position.BandIndex = 8
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object tvScheduleDept13: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept13'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 9
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvScheduleEmpID13: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID13'
            Visible = False
            Width = 55
            Position.BandIndex = 9
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object tvScheduleDept14: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept14'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 9
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvScheduleEmpID14: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID14'
            Visible = False
            Width = 55
            Position.BandIndex = 9
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object tvScheduleDept15: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept15'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 10
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvScheduleCEmpID15: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID15'
            Visible = False
            Width = 55
            Position.BandIndex = 10
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvScheduleDept16: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Dept16'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvScheduleDept01StylesGetContentStyle
            Width = 120
            Position.BandIndex = 11
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvScheduleEmpID16: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EmpID16'
            Visible = False
            Width = 55
            Position.BandIndex = 11
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
        end
        object lvSchedule: TcxGridLevel
          GridView = tvSchedule
        end
      end
    end
    object pnlCross: TPanel
      Left = 1
      Top = 561
      Width = 1809
      Height = 174
      Align = alClient
      TabOrder = 0
      object grdCross: TcxGrid
        Left = 1
        Top = 1
        Width = 1807
        Height = 172
        Align = alClient
        TabOrder = 0
        LookAndFeel.ScrollbarMode = sbmClassic
        object tvCross: TcxGridDBBandedTableView
          DragMode = dmAutomatic
          OnDragDrop = tvCrossDragDrop
          OnDragOver = tvCrossDragOver
          OnMouseDown = tvCrossMouseDown
          OnStartDrag = tvCrossStartDrag
          DataController.DataSource = dsCrossTraining
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.HideSelection = True
          OptionsView.GroupByBox = False
          Styles.Content = dmShopStaffing.styContent
          Styles.BandHeader = dmShopStaffing.styCross
          Bands = <
            item
              Caption = 'CROSS TRAINED per DEPARTMENT'
              Width = 1873
            end>
          object tvCrossID: TcxGridDBBandedColumn
            DataBinding.FieldName = 'ID'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object tvCrossCROS01: TcxGridDBBandedColumn
            Caption = 'Engineering'
            DataBinding.FieldName = 'CROS01'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvCrossCROS01StylesGetContentStyle
            Width = 125
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object tvCrossHOURS01: TcxGridDBBandedColumn
            Caption = 'Hours'
            DataBinding.FieldName = 'HOURS01'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object tvCrossEMPID01: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EMPID01'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object tvCrossCROS02: TcxGridDBBandedColumn
            Caption = 'Milling'
            DataBinding.FieldName = 'CROS02'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvCrossCROS01StylesGetContentStyle
            Width = 221
            Position.BandIndex = 0
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object tvCrossHOURS02: TcxGridDBBandedColumn
            Caption = 'Hours'
            DataBinding.FieldName = 'HOURS02'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 5
            Position.RowIndex = 0
          end
          object tvCrossEMPID02: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EMPID02'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 6
            Position.RowIndex = 0
          end
          object tvCrossCROS03: TcxGridDBBandedColumn
            Caption = 'Face Frame'
            DataBinding.FieldName = 'CROS03'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvCrossCROS01StylesGetContentStyle
            Width = 126
            Position.BandIndex = 0
            Position.ColIndex = 7
            Position.RowIndex = 0
          end
          object tvCrossHOURS03: TcxGridDBBandedColumn
            Caption = 'Hours'
            DataBinding.FieldName = 'HOURS03'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 8
            Position.RowIndex = 0
          end
          object tvCrossEMPID03: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EMPID03'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 9
            Position.RowIndex = 0
          end
          object tvCrossCROS04: TcxGridDBBandedColumn
            Caption = 'Nailing'
            DataBinding.FieldName = 'CROS04'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvCrossCROS01StylesGetContentStyle
            Width = 124
            Position.BandIndex = 0
            Position.ColIndex = 10
            Position.RowIndex = 0
          end
          object tvCrossHOURS04: TcxGridDBBandedColumn
            Caption = 'Hours'
            DataBinding.FieldName = 'HOURS04'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 11
            Position.RowIndex = 0
          end
          object tvCrossEMPID04: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EMPID04'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 12
            Position.RowIndex = 0
          end
          object tvCrossCROS05: TcxGridDBBandedColumn
            Caption = 'Sanding'
            DataBinding.FieldName = 'CROS05'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvCrossCROS01StylesGetContentStyle
            Width = 128
            Position.BandIndex = 0
            Position.ColIndex = 13
            Position.RowIndex = 0
          end
          object tvCrossHOURS05: TcxGridDBBandedColumn
            Caption = 'Hours'
            DataBinding.FieldName = 'HOURS05'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 14
            Position.RowIndex = 0
          end
          object tvCrossEMPID05: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EMPID05'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 15
            Position.RowIndex = 0
          end
          object tvCrossCROS06: TcxGridDBBandedColumn
            Caption = 'Doors'
            DataBinding.FieldName = 'CROS06'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvCrossCROS01StylesGetContentStyle
            Width = 123
            Position.BandIndex = 0
            Position.ColIndex = 16
            Position.RowIndex = 0
          end
          object tvCrossHOURS06: TcxGridDBBandedColumn
            Caption = 'Hours'
            DataBinding.FieldName = 'HOURS06'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 17
            Position.RowIndex = 0
          end
          object tvCrossEMPID06: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EMPID06'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 18
            Position.RowIndex = 0
          end
          object tvCrossCROS07: TcxGridDBBandedColumn
            Caption = 'Finishing'
            DataBinding.FieldName = 'CROS07'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvCrossCROS01StylesGetContentStyle
            Width = 108
            Position.BandIndex = 0
            Position.ColIndex = 19
            Position.RowIndex = 0
          end
          object tvCrossHOURS07: TcxGridDBBandedColumn
            Caption = 'Hours'
            DataBinding.FieldName = 'HOURS07'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 20
            Position.RowIndex = 0
          end
          object tvCrossEMPID07: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EMPID07'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 21
            Position.RowIndex = 0
          end
          object tvCrossCROS08: TcxGridDBBandedColumn
            Caption = 'Finishing Swing'
            DataBinding.FieldName = 'CROS08'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvCrossCROS01StylesGetContentStyle
            Width = 110
            Position.BandIndex = 0
            Position.ColIndex = 22
            Position.RowIndex = 0
          end
          object tvCrossHOURS08: TcxGridDBBandedColumn
            Caption = 'Hours'
            DataBinding.FieldName = 'HOURS08'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 23
            Position.RowIndex = 0
          end
          object tvCrossEMPID08: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EMPID08'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 24
            Position.RowIndex = 0
          end
          object tvCrossCROS09: TcxGridDBBandedColumn
            Caption = 'Custom'
            DataBinding.FieldName = 'CROS09'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvCrossCROS01StylesGetContentStyle
            Width = 127
            Position.BandIndex = 0
            Position.ColIndex = 25
            Position.RowIndex = 0
          end
          object tvCrossHOURS09: TcxGridDBBandedColumn
            Caption = 'Hours'
            DataBinding.FieldName = 'HOURS09'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 26
            Position.RowIndex = 0
          end
          object tvCrossEMPID09: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EMPID09'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 27
            Position.RowIndex = 0
          end
          object tvCrossCROS10: TcxGridDBBandedColumn
            Caption = 'Final Assembly'
            DataBinding.FieldName = 'CROS10'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvCrossCROS01StylesGetContentStyle
            Width = 223
            Position.BandIndex = 0
            Position.ColIndex = 28
            Position.RowIndex = 0
          end
          object tvCrossHOURS10: TcxGridDBBandedColumn
            Caption = 'Hours'
            DataBinding.FieldName = 'HOURS10'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 29
            Position.RowIndex = 0
          end
          object tvCrossEMPID10: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EMPID10'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 30
            Position.RowIndex = 0
          end
          object tvCrossCROS11: TcxGridDBBandedColumn
            Caption = 'Storage'
            DataBinding.FieldName = 'CROS11'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvCrossCROS01StylesGetContentStyle
            Width = 217
            Position.BandIndex = 0
            Position.ColIndex = 31
            Position.RowIndex = 0
          end
          object tvCrossHOURS11: TcxGridDBBandedColumn
            Caption = 'Hours'
            DataBinding.FieldName = 'HOURS11'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 32
            Position.RowIndex = 0
          end
          object tvCrossEMPID11: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EMPID11'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 33
            Position.RowIndex = 0
          end
          object tvCrossCROS12: TcxGridDBBandedColumn
            Caption = 'Work Order'
            DataBinding.FieldName = 'CROS12'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvCrossCROS01StylesGetContentStyle
            Width = 128
            Position.BandIndex = 0
            Position.ColIndex = 34
            Position.RowIndex = 0
          end
          object tvCrossHOURS12: TcxGridDBBandedColumn
            Caption = 'Hours'
            DataBinding.FieldName = 'HOURS12'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 35
            Position.RowIndex = 0
          end
          object tvCrossEMPID12: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EMPID12'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 36
            Position.RowIndex = 0
          end
          object tvCrossCROS13: TcxGridDBBandedColumn
            Caption = 'Molding'
            DataBinding.FieldName = 'CROS13'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvCrossCROS01StylesGetContentStyle
            Width = 113
            Position.BandIndex = 0
            Position.ColIndex = 37
            Position.RowIndex = 0
          end
          object tvCrossHOURS13: TcxGridDBBandedColumn
            Caption = 'Hours'
            DataBinding.FieldName = 'HOURS13'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            Visible = False
            Position.BandIndex = 0
            Position.ColIndex = 38
            Position.RowIndex = 0
          end
          object tvCrossEMPID13: TcxGridDBBandedColumn
            DataBinding.FieldName = 'EMPID13'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
            Position.BandIndex = 0
            Position.ColIndex = 39
            Position.RowIndex = 0
          end
        end
        object lvCross: TcxGridLevel
          GridView = tvCross
        end
      end
    end
  end
  object qryEmployees: TFDQuery
    CachedUpdates = True
    Connection = dmShopStaffing.conMPCS
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :PTODate '
      ''
      'SELECT R.*'
      #9',CASE '
      #9#9'WHEN R.ReportDepartment = '#39'Engineering'#39' THEN '#39'Dept01'#39
      #9#9'WHEN R.ReportDepartment = '#39'Milling'#39' THEN '#39'Dept02'#39
      #9#9'WHEN R.ReportDepartment = '#39'Milling - Swing'#39' THEN '#39'Dept03'#39
      #9#9'WHEN R.ReportDepartment = '#39'Face Frame'#39' THEN '#39'Dept04'#39
      #9#9'WHEN R.ReportDepartment = '#39'Nailing'#39' THEN '#39'Dept05'#39
      #9#9'WHEN R.ReportDepartment = '#39'Sanding'#39' THEN '#39'Dept06'#39
      #9#9'WHEN R.ReportDepartment = '#39'Door'#39' THEN '#39'Dept07'#39
      #9#9'WHEN R.ReportDepartment = '#39'Finishing'#39' THEN '#39'Dept08'#39
      #9#9'WHEN R.ReportDepartment = '#39'Finishing - Swing'#39' THEN '#39'Dept09'#39
      #9#9'WHEN R.ReportDepartment = '#39'Custom'#39' THEN '#39'Dept10'#39
      #9#9'WHEN R.ReportDepartment = '#39'Final Assembly'#39' THEN '#39'Dept11'#39
      
        #9#9'WHEN R.ReportDepartment = '#39'Final Assembly - Swing'#39' THEN '#39'Dept1' +
        '2'#39
      #9#9'WHEN R.ReportDepartment = '#39'Storage'#39' THEN '#39'Dept13'#39
      #9#9'WHEN R.ReportDepartment = '#39'Storage - Swing'#39' THEN '#39'Dept14'#39
      #9#9'WHEN R.ReportDepartment = '#39'Work Order'#39' THEN '#39'Dept15'#39
      
        #9#9'WHEN R.ReportDepartment = '#39'Moulding & Maintenance'#39' THEN '#39'Dept1' +
        '6'#39
      #9' END AS DeptColumnName   '
      'FROM'
      #9'(SELECT'
      #9#9'E.EmployeeID'
      #9#9',E.[Group]'
      
        #9#9',CASE WHEN PTO.Comments IS NULL THEN LEFT(E.FullName, CHARINDE' +
        'X('#39' '#39',E.FullName))+'
      
        #9#9#9#9'CASE WHEN CHARINDEX('#39' '#39', E.FullName) > 0 THEN SUBSTRING(E.Fu' +
        'llName, CHARINDEX('#39' '#39', E.FullName) + 1, 1) ELSE '#39#39' END ELSE RTRI' +
        'M(LEFT(E.FullName, CHARINDEX('#39' '#39',E.FullName))+'
      
        #9#9#9#9'CASE WHEN CHARINDEX('#39' '#39', E.FullName) > 0 THEN SUBSTRING(E.Fu' +
        'llName, CHARINDEX('#39' '#39', E.FullName) + 1, 1) ELSE '#39#39' END + '#39'('#39'+PTO' +
        '.Comments+'#39')'#39') END AS FullName'
      
        #9#9',CASE WHEN E.HireDate >= DATEADD(dd,-7,@DATE) THEN E.HireDate ' +
        'ELSE NULL END AS HireDate'
      
        #9#9',CASE WHEN E.TermDate >= DATEADD(dd,-7,@DATE) THEN E.TermDate ' +
        'ELSE NULL END AS TermDate'
      #9#9',E.SubDept'
      
        #9#9',CASE WHEN D.Department = '#39'Finishing Swing Shift'#39' THEN '#39'Finish' +
        'ing'#39' ELSE D.Department END AS Department'
      #9#9',PTO.PTODate'
      #9#9',PTO.CallIn'
      #9#9',PTO.Partial'
      #9#9',PTO.LOA'
      #9#9',D.SortIndex'
      #9#9',CASE '
      
        #9#9#9'WHEN ISNULL(E.[Group],'#39'A'#39') = '#39'C'#39' THEN CASE WHEN D.Department ' +
        '= '#39'Finishing Swing Shift'#39' THEN '#39'Finishing'#39' ELSE D.Department END' +
        ' + '#39' - Swing'#39' '
      
        #9#9'  ELSE CASE WHEN D.Department = '#39'Finishing Swing Shift'#39' THEN '#39 +
        'Finishing'#39' ELSE D.Department END '
      #9#9' END AS ReportDepartment'
      #9#9',ROW_NUMBER() OVER(PARTITION BY D.SortIndex,CASE '
      
        #9#9#9'WHEN ISNULL(E.[Group],'#39'A'#39') = '#39'C'#39' THEN CASE WHEN D.Department ' +
        '= '#39'Finishing Swing Shift'#39' THEN '#39'Finishing'#39' ELSE D.Department END' +
        ' + '#39' - Swing'#39' '
      
        #9#9'  ELSE CASE WHEN D.Department = '#39'Finishing Swing Shift'#39' THEN '#39 +
        'Finishing'#39' ELSE D.Department END '
      #9#9' END ORDER BY D.SortIndex,E.FullName) AS Row'
      #9'FROM vTraining_Employees E'
      
        #9#9'LEFT OUTER JOIN Employee_PTO PTO ON PTO.EmployeeID = E.Employe' +
        'eID AND CONVERT(VARCHAR(10),PTO.PTODate,120) = CONVERT(VARCHAR(1' +
        '0),@DATE,120)'
      
        #9#9'INNER JOIN Training_Department D ON CASE WHEN D.Department = '#39 +
        'Work Order'#39' THEN '#39'12 - Work Order'#39' ELSE D.SubDept END = '
      #9#9#9'CASE '
      #9#9#9#9'WHEN E.SubDept = '#39'05 - Door'#39' THEN '#39'04 - Door'#39' '
      #9#9#9#9'WHEN E.SubDept = '#39'04 - Nailing'#39' THEN '#39'05 - Nailing'#39' '
      #9#9#9'ELSE E.SubDept '
      #9#9#9'END'
      
        #9#9'LEFT OUTER JOIN HR.dbo.vEmployeeList EL ON EL.BadgeNumber = E.' +
        'BadgeNumber'
      #9'WHERE ISNULL(E.Position,'#39#39') NOT LIKE '#39'%Manager%'#39' '
      
        #9#9'AND (E.TermDate IS NULL OR CONVERT(VARCHAR(10),E.TermDate,120)' +
        ' >= CONVERT(VARCHAR(10),DATEADD(dd,-7,@DATE),120)) '
      #9#9'AND E.FullName IS NOT NULL '
      #9#9'AND EL.Department <> '#39'Maintenance'#39'  '
      #9') R'
      'ORDER BY R.SortIndex, R.FullName')
    Left = 160
    Top = 160
    ParamData = <
      item
        Name = 'PTODATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    object qryEmployeesEmployeeID: TFMTBCDField
      AutoGenerateValue = arAutoInc
      FieldName = 'EmployeeID'
      Origin = 'EmployeeID'
      ProviderFlags = [pfInWhere]
      ReadOnly = True
      Precision = 18
      Size = 0
    end
    object qryEmployeesGroup: TWideStringField
      FieldName = 'Group'
      Origin = '[Group]'
      Size = 50
    end
    object qryEmployeesFullName: TWideStringField
      FieldName = 'FullName'
      Origin = 'FullName'
      ReadOnly = True
      Size = 1103
    end
    object qryEmployeesHireDate: TSQLTimeStampField
      FieldName = 'HireDate'
      Origin = 'HireDate'
      ReadOnly = True
    end
    object qryEmployeesTermDate: TSQLTimeStampField
      FieldName = 'TermDate'
      Origin = 'TermDate'
      ReadOnly = True
    end
    object qryEmployeesSubDept: TWideStringField
      FieldName = 'SubDept'
      Origin = 'SubDept'
      Size = 50
    end
    object qryEmployeesDepartment: TStringField
      FieldName = 'Department'
      Origin = 'Department'
      ReadOnly = True
      Required = True
      Size = 50
    end
    object qryEmployeesPTODate: TSQLTimeStampField
      FieldName = 'PTODate'
      Origin = 'PTODate'
    end
    object qryEmployeesCallIn: TBooleanField
      FieldName = 'CallIn'
      Origin = 'CallIn'
    end
    object qryEmployeesPartial: TBooleanField
      FieldName = 'Partial'
      Origin = 'Partial'
    end
    object qryEmployeesLOA: TBooleanField
      FieldName = 'LOA'
      Origin = 'LOA'
    end
    object qryEmployeesSortIndex: TIntegerField
      FieldName = 'SortIndex'
      Origin = 'SortIndex'
    end
    object qryEmployeesReportDepartment: TStringField
      FieldName = 'ReportDepartment'
      Origin = 'ReportDepartment'
      Required = True
      Size = 58
    end
    object qryEmployeesRow: TLargeintField
      FieldName = 'Row'
      Origin = 'Row'
    end
    object qryEmployeesDeptColumnName: TStringField
      FieldName = 'DeptColumnName'
      Origin = 'DeptColumnName'
      Size = 6
    end
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 160
    Top = 208
  end
  object datCrossTrained: TFDQuery
    CachedUpdates = True
    Connection = dmShopStaffing.conMPCS
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :Date '
      ''
      'SELECT CT.EmployeeID, E.FullName AS FullName, CT.CrossDepartment'
      'FROM Training_CrossTrained CT'
      
        #9'INNER JOIN vTraining_Employees E ON E.EmployeeID = CT.EmployeeI' +
        'D'
      
        #9'INNER JOIN Training_Department D ON D.Department = CT.CrossDepa' +
        'rtment'
      
        #9'LEFT OUTER JOIN Employee_PTO PTO ON PTO.EmployeeID = CT.Employe' +
        'eID AND CONVERT(VARCHAR(10),PTO.PTODate,120) = CONVERT(VARCHAR(1' +
        '0),@DATE,120)'
      'WHERE PTO.ID IS NULL AND ISNULL(CT.CrossTrained,0) = 1'#9' ')
    Left = 136
    Top = 512
    ParamData = <
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45544d
      end>
    object datCrossTrainedEmployeeID: TIntegerField
      FieldName = 'EmployeeID'
      Origin = 'EmployeeID'
      Required = True
    end
    object datCrossTrainedFullName: TWideStringField
      FieldName = 'FullName'
      Origin = 'FullName'
      ReadOnly = True
      Size = 101
    end
    object datCrossTrainedCrossDepartment: TStringField
      FieldName = 'CrossDepartment'
      Origin = 'CrossDepartment'
      Required = True
      Size = 50
    end
    object datCrossTrainedMove: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'Move'
    end
  end
  object dsCrossTrained: TDataSource
    DataSet = datCrossTrained
    Left = 136
    Top = 544
  end
  object qryStaff: TFDQuery
    Connection = dmShopStaffing.conMPCS
    SQL.Strings = (
      'DECLARE @NEEDEDDEPT VARCHAR(50) = :NeededDept'
      'DECLARE @FROMDEPT VARCHAR(50) = :FromDept'
      'DECLARE @PTODATE DATETIME = :PTODate'
      ''
      'SELECT CT.EmployeeID'
      
        #9',CASE WHEN PTO.Comments IS NULL THEN LEFT(E.FullName, CHARINDEX' +
        '('#39' '#39',E.FullName))+'
      
        #9#9#9'CASE WHEN CHARINDEX('#39' '#39', E.FullName) > 0 THEN SUBSTRING(E.Ful' +
        'lName, CHARINDEX('#39' '#39', E.FullName) + 1, 1) ELSE '#39#39' END ELSE RTRIM' +
        '(LEFT(E.FullName, CHARINDEX('#39' '#39',E.FullName))+'
      
        #9#9#9'CASE WHEN CHARINDEX('#39' '#39', E.FullName) > 0 THEN SUBSTRING(E.Ful' +
        'lName, CHARINDEX('#39' '#39', E.FullName) + 1, 1) ELSE '#39#39' END + '#39'('#39'+PTO.' +
        'Comments+'#39')'#39') END AS FullName'
      #9',CT.CrossDepartment AS NeededDept'
      #9',E.Dept AS FromDept'
      'FROM Training_CrossTrained CT'
      
        #9'INNER JOIN vTraining_Employees E ON E.EmployeeID = CT.EmployeeI' +
        'D'
      
        #9'LEFT OUTER JOIN Employee_PTO PTO ON PTO.EmployeeID = E.Employee' +
        'ID AND CONVERT(VARCHAR(10),PTO.PTODate,120) = CONVERT(VARCHAR(10' +
        '),@PTODATE,120)'
      
        'WHERE CT.CrossDepartment = @NEEDEDDEPT AND ISNULL(CT.CrossTraine' +
        'd,0) = 1'
      #9'AND E.Dept = @FROMDEPT'
      #9#9'AND PTO.PTODate IS NULL'
      #9#9'AND ISNULL(PTO.CallIn,0) = 0'
      #9#9'AND ISNULL(PTO.Partial,0) = 0'
      #9#9'AND ISNULL(PTO.LOA,0) = 0')
    Left = 768
    Top = 136
    ParamData = <
      item
        Name = 'NEEDEDDEPT'
        DataType = ftString
        ParamType = ptInput
        Value = 'Custom'
      end
      item
        Name = 'FROMDEPT'
        DataType = ftString
        ParamType = ptInput
        Value = 'Milling'
      end
      item
        Name = 'PTODATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsStuff: TDataSource
    DataSet = qryStaff
    Left = 768
    Top = 168
  end
  object datMoved: TdxMemData
    Indexes = <>
    SortOptions = []
    SortedFields = 'Recid'
    Left = 848
    Top = 232
    object IntegerField1: TIntegerField
      FieldName = 'EmployeeID'
    end
    object StringField1: TStringField
      FieldName = 'FullName'
      Size = 150
    end
    object FromDept: TStringField
      FieldName = 'FromDept'
      Size = 50
    end
    object ToDept: TStringField
      FieldName = 'ToDept'
      Size = 50
    end
    object datMovedOriginalDept: TStringField
      FieldName = 'OriginalDept'
    end
    object datMovedOriginalRow: TIntegerField
      FieldName = 'OriginalRow'
    end
  end
  object dsMoved: TDataSource
    DataSet = datMoved
    Left = 912
    Top = 232
  end
  object mReport: TdxMemData
    Indexes = <>
    SortOptions = []
    SortedFields = 'Row'
    Left = 740
    Top = 258
    object mReportRow: TIntegerField
      FieldName = 'Row'
    end
    object mReportDept01: TStringField
      FieldName = 'Dept01'
      Size = 150
    end
    object mReportDept02: TStringField
      FieldName = 'Dept02'
      Size = 150
    end
    object mReportDept03: TStringField
      FieldName = 'Dept03'
      Size = 150
    end
    object mReportDept04: TStringField
      FieldName = 'Dept04'
      Size = 150
    end
    object mReportDept05: TStringField
      FieldName = 'Dept05'
      Size = 150
    end
    object mReportDept06: TStringField
      FieldName = 'Dept06'
      Size = 150
    end
    object mReportDept07: TStringField
      FieldName = 'Dept07'
      Size = 150
    end
    object mReportDept08: TStringField
      FieldName = 'Dept08'
      Size = 150
    end
    object mReportDept09: TStringField
      FieldName = 'Dept09'
      Size = 150
    end
    object mReportDept10: TStringField
      FieldName = 'Dept10'
      Size = 150
    end
    object mReportDept11: TStringField
      FieldName = 'Dept11'
      Size = 150
    end
    object mReportDept12: TStringField
      FieldName = 'Dept12'
      Size = 150
    end
    object mReportDept13: TStringField
      FieldName = 'Dept13'
      Size = 150
    end
    object mReportDept14: TStringField
      FieldName = 'Dept14'
      Size = 150
    end
    object mReportDept15: TStringField
      FieldName = 'Dept15'
      Size = 150
    end
    object mReportDept16: TStringField
      FieldName = 'Dept16'
      Size = 150
    end
    object mReportEmpID01: TIntegerField
      FieldName = 'EmpID01'
    end
    object mReportEmpID02: TIntegerField
      FieldName = 'EmpID02'
    end
    object mReportEmpID03: TIntegerField
      FieldName = 'EmpID03'
    end
    object mReportEmpID04: TIntegerField
      FieldName = 'EmpID04'
    end
    object mReportEmpID05: TIntegerField
      FieldName = 'EmpID05'
    end
    object mReportEmpID06: TIntegerField
      FieldName = 'EmpID06'
    end
    object mReportEmpID07: TIntegerField
      FieldName = 'EmpID07'
    end
    object mReportEmpID08: TIntegerField
      FieldName = 'EmpID08'
    end
    object mReportEmpID09: TIntegerField
      FieldName = 'EmpID09'
    end
    object mReportEmpID10: TIntegerField
      FieldName = 'EmpID10'
    end
    object mReportEmpID11: TIntegerField
      FieldName = 'EmpID11'
    end
    object mReportEmpID12: TIntegerField
      FieldName = 'EmpID12'
    end
    object mReportEmpID13: TIntegerField
      FieldName = 'EmpID13'
    end
    object mReportEmpID14: TIntegerField
      FieldName = 'EmpID14'
    end
    object mReportEmpID15: TIntegerField
      FieldName = 'EmpID15'
    end
    object mReportEmpID16: TIntegerField
      FieldName = 'EmpID16'
    end
  end
  object dsReport: TDataSource
    DataSet = mReport
    Left = 740
    Top = 306
  end
  object qryDepartments: TFDQuery
    Connection = dmShopStaffing.conMPCS
    SQL.Strings = (
      'SELECT'
      #9' DeptNo'
      
        #9',CASE WHEN Department = '#39'Finishing Swing Shift'#39' THEN '#39'Finishing' +
        ' - Swing'#39' ELSE Department END AS Department'
      #9',SortIndex'
      'FROM vTraining_Department'
      'WHERE SortIndex IS NOT NULL'
      'ORDER BY SortIndex')
    Left = 604
    Top = 418
  end
  object qrySummary: TFDQuery
    OnCalcFields = qrySummaryCalcFields
    CachedUpdates = True
    Connection = dmShopStaffing.conMPCS
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :PTODate '
      ''
      'SELECT R.* '
      #9',CASE '
      #9#9'WHEN R.Department = '#39'Engineering'#39' THEN '#39'Dept01'#39
      #9#9'WHEN R.Department = '#39'Milling'#39' THEN '#39'Dept02'#39
      #9#9'WHEN R.Department = '#39'Milling - Swing'#39' THEN '#39'Dept03'#39
      #9#9'WHEN R.Department = '#39'Face Frame'#39' THEN '#39'Dept04'#39
      #9#9'WHEN R.Department = '#39'Nailing'#39' THEN '#39'Dept05'#39
      #9#9'WHEN R.Department = '#39'Sanding'#39' THEN '#39'Dept06'#39
      #9#9'WHEN R.Department = '#39'Door'#39' THEN '#39'Dept07'#39
      #9#9'WHEN R.Department = '#39'Finishing'#39' THEN '#39'Dept08'#39
      #9#9'WHEN R.Department = '#39'Finishing - Swing'#39' THEN '#39'Dept09'#39
      #9#9'WHEN R.Department = '#39'Custom'#39' THEN '#39'Dept10'#39
      #9#9'WHEN R.Department = '#39'Final Assembly'#39' THEN '#39'Dept11'#39
      #9#9'WHEN R.Department = '#39'Final Assembly - Swing'#39' THEN '#39'Dept12'#39
      #9#9'WHEN R.Department = '#39'Storage'#39' THEN '#39'Dept13'#39
      #9#9'WHEN R.Department = '#39'Storage - Swing'#39' THEN '#39'Dept14'#39
      #9#9'WHEN R.Department = '#39'Work Order'#39' THEN '#39'Dept15'#39
      #9#9'WHEN R.Department = '#39'Moulding & Maintenance'#39' THEN '#39'Dept16'#39
      #9' END AS DeptColumnName '#9#9#9#9
      'FROM '
      #9'(SELECT '
      
        #9#9'CASE WHEN WL.Department ='#39'Finishing Swing Shift'#39' THEN '#39'Finishi' +
        'ng - Swing'#39' ELSE WL.Department END AS Department'
      #9#9',WL.IncludeInAvailable'
      
        #9#9',CASE WHEN CAST(@DATE AS DATE) = CAST(GETDATE() AS DATE) THEN ' +
        'WL.Calc ELSE WL.ActualBodies END AS [WorkLoad]'
      #9#9',AV.Available AS Available'
      #9'FROM'
      #9'('
      #9#9'SELECT'
      #9#9#9' D.Department'
      #9#9#9',CAST(D.IncludeInAvailable AS BIT) IncludeInAvailable'
      
        #9#9#9',ROUND((SELECT SUM(ActualBodies) AS ActualBodies FROM Mfg_Wor' +
        'kload WHERE Schedule = '#39'(00) Today'#39' AND Department = D.Departmen' +
        't GROUP BY Department),0) AS Calc'
      #9#9#9',ROUND(SUM(CASE '
      
        #9#9#9#9'WHEN MTQ.RemainingQty <> 0 AND MRL.Baseline_UnitsPerHour <> ' +
        '0 AND CB.EmpTaskHours <> 0 THEN MTQ.RemainingQty / MRL.Baseline_' +
        'UnitsPerHour / TD.ProductivityPercent / CB.EmpTaskHours'
      #9#9#9' ELSE 0'
      #9#9#9' END),0) AS ActualBodies'
      #9#9'FROM Training_Department D'
      
        #9#9#9'LEFT OUTER JOIN dbo.Manuf_Reference_Labor AS MRL ON D.Sort_De' +
        'pt = MRL.Sort_Dept'
      
        #9#9#9'LEFT OUTER JOIN dbo.SaveSchedule AS MTQ ON MTQ.TaskID = MRL.L' +
        'aborID AND (CAST(MTQ.ScheduledDate AS DATE) = CAST(@DATE AS DATE' +
        '))'
      
        #9#9#9'LEFT OUTER JOIN Calendar AS CB ON CAST(CB.CalendarDays AS DAT' +
        'E) = CAST(@DATE AS DATE)'
      
        #9#9#9'LEFT OUTER JOIN dbo.Manuf_Task_Department AS TD ON TD.TaskDep' +
        'artmentID = MRL.TaskDepartmentID'
      #9#9'GROUP BY '
      #9#9#9'D.Department'
      #9#9#9',D.IncludeInAvailable'
      #9#9'UNION ALL'
      #9#9'SELECT'#39'Milling - Swing'#39',1,0,0'
      #9#9'UNION ALL'
      #9#9'SELECT'#39'Final Assembly - Swing'#39',1,0,0'
      #9#9'UNION ALL'
      #9#9'SELECT'#39'Storage - Swing'#39',1,0,0'
      #9#9') WL'
      #9'LEFT OUTER JOIN'
      #9#9'('
      #9'SELECT '
      #9#9'E.DEpt AS Department'
      #9#9',COUNT(E.EmployeeID) AS Available'
      #9'FROM vTraining_Employees E'
      
        #9#9'LEFT OUTER JOIN Employee_PTO PTO ON PTO.EmployeeID = E.Employe' +
        'eID AND CONVERT(VARCHAR(10),PTO.PTODate,120) = CONVERT(VARCHAR(1' +
        '0),@DATE,120) AND ISNULL(PTO.Partial,0) = 0'
      
        #9#9'LEFT OUTER JOIN HR.dbo.vEmployeeList EL ON EL.BadgeNumber = E.' +
        'BadgeNumber'
      #9'WHERE E.TermDate IS NULL AND ISNUMERIC(LEFT(E.SubDept,2)) = 1'
      #9#9'AND ISNULL(E.Position,'#39#39') NOT LIKE '#39'%Manager%'#39' '
      
        #9#9'AND (E.TermDate IS NULL OR CONVERT(VARCHAR(10),E.TermDate,120)' +
        ' >= CONVERT(VARCHAR(10),DATEADD(dd,-7,@DATE),120))'
      #9#9'AND E.FullName IS NOT NULL'
      #9#9'AND PTO.ID IS NULL'
      #9#9'AND EL.Department <> '#39'Maintenance'#39'         '
      #9'GROUP BY E.Dept'
      #9') AV ON AV.Department = WL.Department) R'
      'ORDER BY R.Department'
      '')
    Left = 588
    Top = 202
    ParamData = <
      item
        Name = 'PTODATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    object qrySummaryDepartment: TStringField
      FieldName = 'Department'
      Origin = 'Department'
      ReadOnly = True
      Required = True
      Size = 58
    end
    object qrySummaryIncludeInAvailable: TIntegerField
      FieldName = 'IncludeInAvailable'
      Origin = 'IncludeInAvailable'
      ReadOnly = True
    end
    object qrySummaryWorkLoad: TFloatField
      FieldName = 'WorkLoad'
      Origin = 'WorkLoad'
      ReadOnly = True
    end
    object qrySummaryAvailable: TIntegerField
      FieldName = 'Available'
      Origin = 'Available'
    end
    object qrySummaryDeptColumnName: TStringField
      FieldName = 'DeptColumnName'
      Origin = 'DeptColumnName'
      ReadOnly = True
      Size = 6
    end
    object qrySummaryDiff: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'Diff'
    end
  end
  object updCallins: TFDCommand
    Connection = dmShopStaffing.conMPCS
    CommandText.Strings = (
      'DECLARE @EMPID INT =  :EmployeeID'
      'DECLARE @DATE DATETIME = :PTODate'
      'DECLARE @FOUND INT = 0'
      ''
      'SELECT @FOUND = COUNT(*)'
      'FROM Employee_PTO '
      'WHERE EmployeeID = @EMPID '
      #9'AND PTODate = @DATE AND CallIn = 1'
      ''
      'IF @FOUND = 0'
      'BEGIN'
      
        #9'INSERT INTO Employee_PTO (EmployeeID, PTODate, CallIn) VALUES (' +
        '@EMPID, @DATE, 1);'
      'END')
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTODATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    Left = 316
    Top = 202
  end
  object delCallin: TFDCommand
    Connection = dmShopStaffing.conMPCS
    CommandText.Strings = (
      'DECLARE @EMPID INT =  :EmployeeID'
      'DECLARE @DATE DATETIME = :PTODate'
      ''
      
        'DELETE FROM Employee_PTO WHERE EmployeeID = @EMPID AND PTODate =' +
        ' @DATE'
      ''
      '')
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTODATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    Left = 316
    Top = 250
  end
  object dsCrossTraining: TDataSource
    DataSet = qryCrossTraining
    Left = 376
    Top = 457
  end
  object qryCrossTraining: TFDQuery
    Connection = dmShopStaffing.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @SQL'#9#9'VARCHAR(MAX) = '#39#39
      'DECLARE @TEMPSQL'#9'VARCHAR(MAX)'
      'DECLARE @CONSTSQL'#9'VARCHAR(MAX)'
      'DECLARE @PTODATE'#9'DATETIME = :PTODATE'
      'DECLARE @DEPTNO'#9#9'CHAR(2)'
      ''
      'IF (OBJECT_ID('#39'TEMPDB..#tmpCrossTrain'#39') IS NOT NULL)'
      #9'DROP TABLE #tmpCrossTrain'
      ''
      'CREATE TABLE #tmpCrossTrain'
      #9'(EmployeeID INT, WorkDept VARCHAR(50),'#9'FullName VARCHAR(150))'
      ''
      'INSERT INTO #tmpCrossTrain '
      'SELECT CT.EmployeeID, CT.CrossDepartment'
      #9',ISNULL(CASE '
      #9#9'WHEN E.SubDept = '#39'01 - Engineering'#39' THEN '#39'1'#39
      #9#9'WHEN E.SubDept = '#39'02 - Milling'#39' THEN '#39'2'#39
      #9#9'WHEN E.SubDept = '#39'03 - Face Frame'#39' THEN '#39'4'#39
      #9#9'WHEN E.SubDept = '#39'04 - Nailing'#39' THEN '#39'5'#39
      #9#9'WHEN E.SubDept = '#39'05 - Door'#39' THEN '#39'7'#39
      #9#9'WHEN E.SubDept = '#39'05 - Line Sanding'#39' THEN '#39'6'#39
      #9#9'WHEN E.SubDept = '#39'06 - Custom'#39' THEN '#39'10'#39
      #9#9'WHEN E.SubDept = '#39'07 - Finishing'#39' THEN '#39'8'#39
      #9#9'WHEN E.SubDept = '#39'07 - Finishing Swing Shift'#39' THEN '#39'12'#39
      #9#9'WHEN E.SubDept = '#39'08 - Final Assembly'#39' THEN '#39'11'#39
      #9#9'WHEN E.SubDept = '#39'09 - Moulding & Maintenance'#39' THEN '#39'16'#39
      #9#9'WHEN E.SubDept = '#39'10 - Storage'#39' THEN '#39'13'#39
      #9#9'WHEN E.SubDept = '#39'12 - Work Order'#39' THEN '#39'15'#39
      #9'END,'#39'0'#39') + '#39'-'#39'+'
      #9#9'LEFT(E.FullName, CHARINDEX('#39' '#39',E.FullName))+'
      
        #9#9#9'CASE WHEN CHARINDEX('#39' '#39', E.FullName) > 0 THEN SUBSTRING(E.Ful' +
        'lName, CHARINDEX('#39' '#39', E.FullName) + 1, 1) ELSE '#39#39' END AS FullNam' +
        'e'
      'FROM Training_CrossTrained CT'
      
        #9'INNER JOIN vTraining_Employees E ON E.EmployeeID = CT.EmployeeI' +
        'D'
      
        #9'INNER JOIN Training_Department D ON D.Department = CT.CrossDepa' +
        'rtment'
      
        #9'LEFT OUTER JOIN Employee_PTO PTO ON PTO.EmployeeID = CT.Employe' +
        'eID AND CONVERT(VARCHAR(10),PTO.PTODate,120) = CONVERT(VARCHAR(1' +
        '0),@PTODATE,120)'
      
        'WHERE PTO.ID IS NULL AND ISNULL(CT.CrossTrained,0) = 1 AND E.Pos' +
        'ition NOT LIKE '#39'%manager%'#39
      ''
      ''
      '/************************************************************/'
      ''
      'IF (OBJECT_ID('#39'TEMPDB..#tmpCrossSchedule'#39') IS NOT NULL)'
      #9'DROP TABLE #tmpCrossSchedule'
      #160
      'CREATE TABLE #tmpCrossSchedule'
      '('
      #9'ID INT,'
      #9'CROS01 VARCHAR(100),'
      #9'CROS02 VARCHAR(100),'
      #9'CROS03 VARCHAR(100),'
      #9'CROS04 VARCHAR(100),'
      #9'CROS05 VARCHAR(100),'
      #9'CROS06 VARCHAR(100),'
      #9'CROS07 VARCHAR(100),'
      #9'CROS08 VARCHAR(100),'
      #9'CROS09 VARCHAR(100),'
      #9'CROS10 VARCHAR(100),'
      #9'CROS11 VARCHAR(100),'
      #9'CROS12 VARCHAR(100),'
      #9'CROS13 VARCHAR(100),'
      #9'EMPID01 INT,'
      #9'EMPID02 INT,'
      #9'EMPID03 INT,'
      #9'EMPID04 INT,'
      #9'EMPID05 INT,'
      #9'EMPID06 INT,'
      #9'EMPID07 INT,'
      #9'EMPID08 INT,'
      #9'EMPID09 INT,'
      #9'EMPID10 INT,'
      #9'EMPID11 INT,'
      #9'EMPID12 INT,'
      #9'EMPID13 INT'
      ')'
      ''
      'DECLARE @COUNT INT = 0'
      'DECLARE @CONST_SQL VARCHAR(MAX)'
      ''
      'SET @SQL = '#39#39
      ''
      'SET @CONST_SQL ='
      #39';WITH periodsales AS ('
      
        #9'SELECT ROW_NUMBER() OVER(ORDER BY E.FullName) AS ID,D.Departmen' +
        't,E.FullName, E.EmployeeID '
      
        #9'FROM #tmpCrossTrain E INNER JOIN Training_Department D ON E.Wor' +
        'kDept = D.Department'
      #9'WHERE D.Department = '#39#39'<DEPT>'#39#39
      #9'GROUP BY D.Department,E.WorkDept, E.FullName, E.EmployeeID)'
      
        'MERGE #tmpCrossSchedule su USING periodsales sa ON su.ID = sa.ID' +
        ' '
      
        #9'WHEN MATCHED THEN UPDATE SET su.CROS<COUNT> = sa.FullName, su.E' +
        'MPID<COUNT> = sa.EmployeeID'
      
        #9'WHEN NOT MATCHED BY TARGET THEN INSERT (ID, CROS<COUNT>,EMPID<C' +
        'OUNT>) VALUES (sa.ID, sa.FullName, sa.EmployeeID);'#39
      ''
      'IF CURSOR_STATUS('#39'global'#39','#39'cursorTable'#39')>=-1'
      'BEGIN'
      #9'DEALLOCATE cursorTable'
      'END'
      #160
      'DECLARE @DEPT varchar(50)'
      #160
      'DECLARE cursorTable CURSOR FOR'
      
        'SELECT DeptNo, Department FROM Training_Department WHERE SortInd' +
        'ex IS NOT NULL ORDER BY SortIndex'
      #160
      'OPEN cursorTable'
      #160
      '-- Perform the first fetch.'
      'FETCH NEXT FROM cursorTable INTO @DEPTNO, @DEPT'
      #160
      
        '-- Check @@FETCH_STATUS to see if there are any more rows to fet' +
        'ch.'
      'WHILE @@FETCH_STATUS = 0'
      'BEGIN'
      '   -- This is executed as long as the previous fetch succeeds.'
      '   -- Do stuff'
      #9'SET @COUNT = @COUNT + 1'
      ''
      #9'SET @SQL = @CONST_SQL'
      #9'SET @SQL = REPLACE(@SQL,'#39'<COUNT>'#39',FORMAT(@COUNT,'#39'00'#39'))'
      #9'SET @SQL = REPLACE(@SQL,'#39'<DEPT>'#39',@DEPT)'
      ''
      #9'PRINT @SQL'
      #9'EXEC (@SQL)'
      ''
      #9'FETCH NEXT FROM cursorTable INTO @DEPTNO, @DEPT'
      'END'
      #160
      'CLOSE cursorTable;'
      'DEALLOCATE cursorTable;'
      ''
      'SELECT * FROM #tmpCrossSchedule'
      ''
      'IF (OBJECT_ID('#39'TEMPDB..#tmpCrossTrain'#39') IS NOT NULL)'
      #9'DROP TABLE #tmpCrossTrain'
      ''
      'IF (OBJECT_ID('#39'TEMPDB..#tmpCrossSchedule'#39') IS NOT NULL)'
      #9'DROP TABLE #tmpCrossSchedule'
      '')
    Left = 377
    Top = 402
    ParamData = <
      item
        Name = 'PTODATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45544d
      end>
  end
  object qryUser: TFDQuery
    Connection = dmShopStaffing.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM gasBinder.dbo.Users '
      'WHERE UserID = :UserID'
      '')
    Left = 260
    Top = 402
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object mmEmployee: TMainMenu
    Left = 80
    Top = 400
    object Employee1: TMenuItem
      Caption = 'Employee'
      object CancelCallin1: TMenuItem
        Caption = 'Cancel Call in'
        OnClick = CancelCallin1Click
      end
      object EmployeePTO1: TMenuItem
        Caption = 'Employee PTO'
        OnClick = EmployeePTO1Click
      end
    end
  end
  object dsSummary: TDataSource
    DataSet = qrySummary
    Left = 588
    Top = 258
  end
  object qryBandSummary: TFDQuery
    OnCalcFields = qryBandSummaryCalcFields
    Connection = dmShopStaffing.conMPCS
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :PTODate '
      'SELECT R.*'
      #9',CASE '
      #9#9'WHEN R.Department = '#39'Engineering'#39' THEN '#39'Dept01'#39
      #9#9'WHEN R.Department = '#39'Milling'#39' THEN '#39'Dept02'#39
      #9#9'WHEN R.Department = '#39'Milling - Swing'#39' THEN '#39'Dept03'#39
      #9#9'WHEN R.Department = '#39'Face Frame'#39' THEN '#39'Dept04'#39
      #9#9'WHEN R.Department = '#39'Nailing'#39' THEN '#39'Dept05'#39
      #9#9'WHEN R.Department = '#39'Sanding'#39' THEN '#39'Dept06'#39
      #9#9'WHEN R.Department = '#39'Door'#39' THEN '#39'Dept07'#39
      #9#9'WHEN R.Department = '#39'Finishing'#39' THEN '#39'Dept08'#39
      #9#9'WHEN R.Department = '#39'Finishing - Swing'#39' THEN '#39'Dept09'#39
      #9#9'WHEN R.Department = '#39'Custom'#39' THEN '#39'Dept10'#39
      #9#9'WHEN R.Department = '#39'Final Assembly'#39' THEN '#39'Dept11'#39
      #9#9'WHEN R.Department = '#39'Final Assembly - Swing'#39' THEN '#39'Dept12'#39
      #9#9'WHEN R.Department = '#39'Storage'#39' THEN '#39'Dept13'#39
      #9#9'WHEN R.Department = '#39'Storage - Swing'#39' THEN '#39'Dept14'#39
      #9#9'WHEN R.Department = '#39'Work Order'#39' THEN '#39'Dept15'#39
      #9#9'WHEN R.Department = '#39'Molding'#39' THEN '#39'Dept16'#39
      #9' END AS DeptColumnName '
      'FROM'
      #9'(SELECT '
      #9#9'CASE '
      #9#9#9'WHEN WL.Department ='#39'Finishing Swing Shift'#39' THEN '#39'Finishing'#39' '
      #9#9#9'WHEN WL.Department ='#39'Moulding & Maintenance'#39' THEN '#39'Molding'#39
      #9#9'ELSE WL.Department END AS Department'
      #9#9',WL.IncludeInAvailable'
      
        #9#9',CASE WHEN CAST(@DATE AS DATE) = CAST(GETDATE() AS DATE) THEN ' +
        'WL.Calc ELSE WL.ActualBodies END AS [WorkLoad]'
      #9#9',AV.Available AS Available'
      #9'FROM'
      #9'('
      #9#9'SELECT'
      #9#9#9' D.Department'
      #9#9#9',CAST(D.IncludeInAvailable AS BIT) IncludeInAvailable'
      
        #9#9#9',ROUND((SELECT SUM(ActualBodies) AS ActualBodies FROM Mfg_Wor' +
        'kload WHERE Schedule = '#39'(00) Today'#39' AND Department = D.Departmen' +
        't GROUP BY Department),0) AS Calc'
      #9#9#9',(SUM(CASE '
      
        #9#9#9#9'WHEN MTQ.RemainingQty <> 0 AND MRL.Baseline_UnitsPerHour <> ' +
        '0 AND CB.EmpTaskHours <> 0 THEN MTQ.RemainingQty / MRL.Baseline_' +
        'UnitsPerHour / TD.ProductivityPercent / CB.EmpTaskHours'
      #9#9#9' ELSE 0'
      #9#9#9' END)) AS ActualBodies'
      #9#9'FROM Training_Department D'
      
        #9#9#9'LEFT OUTER JOIN dbo.Manuf_Reference_Labor AS MRL ON D.Sort_De' +
        'pt = MRL.Sort_Dept'
      
        #9#9#9'LEFT OUTER JOIN dbo.SaveSchedule AS MTQ ON MTQ.TaskID = MRL.L' +
        'aborID AND (CAST(MTQ.ScheduledDate AS DATE) = CAST(@DATE AS DATE' +
        '))'
      
        #9#9#9'LEFT OUTER JOIN Calendar AS CB ON CAST(CB.CalendarDays AS DAT' +
        'E) = CAST(@DATE AS DATE)'
      
        #9#9#9'LEFT OUTER JOIN dbo.Manuf_Task_Department AS TD ON TD.TaskDep' +
        'artmentID = MRL.TaskDepartmentID'
      #9#9'WHERE D.Department <> '#39'Finishing Swing Shift'#39
      #9#9'GROUP BY '
      #9#9#9'D.Department'
      #9#9#9',D.IncludeInAvailable'
      #9#9') WL'
      #9'LEFT OUTER JOIN'
      #9#9'('
      #9'SELECT '
      #9#9'CASE WHEN E.Dept ='#39'Finishing Swing Shift'#39' THEN '#39'Finishing'#39' '
      #9#9#9'WHEN E.Dept = '#39'Milling - Swing'#39' THEN '#39'Milling'#39
      #9#9#9'WHEN E.Dept = '#39'Storage - Swing'#39' THEN '#39'Storage'#39' '
      #9#9#9'ELSE E.Dept END AS Department'
      #9#9',COUNT(E.EmployeeID) AS Available'
      #9'FROM vTraining_Employees E'
      
        #9#9'LEFT OUTER JOIN Employee_PTO PTO ON PTO.EmployeeID = E.Employe' +
        'eID AND CONVERT(VARCHAR(10),PTO.PTODate,120) = CONVERT(VARCHAR(1' +
        '0),@DATE,120)  AND ISNULL(PTO.Partial,0) = 0'
      
        #9#9'LEFT OUTER JOIN HR.dbo.vEmployeeList EL ON EL.BadgeNumber = E.' +
        'BadgeNumber'
      #9'WHERE E.TermDate IS NULL AND ISNUMERIC(LEFT(E.SubDept,2)) = 1'
      #9#9'AND ISNULL(E.Position,'#39#39') NOT LIKE '#39'%Manager%'#39' '
      
        #9#9'AND (E.TermDate IS NULL OR CONVERT(VARCHAR(10),E.TermDate,120)' +
        ' >= CONVERT(VARCHAR(10),DATEADD(dd,-7,@DATE),120))'
      #9#9'AND E.FullName IS NOT NULL '
      ' '#9#9'AND PTO.ID IS NULL'
      #9#9'AND EL.Department <> '#39'Maintenance'#39'         '
      
        #9'GROUP BY CASE WHEN E.Dept ='#39'Finishing Swing Shift'#39' THEN '#39'Finish' +
        'ing'#39' '
      #9#9#9'WHEN E.Dept = '#39'Milling - Swing'#39' THEN '#39'Milling'#39
      #9#9#9'WHEN E.Dept = '#39'Storage - Swing'#39' THEN '#39'Storage'#39' '
      #9#9#9'ELSE E.Dept END'
      #9') AV ON AV.Department = WL.Department) R'
      'ORDER BY R.Department'
      '')
    Left = 452
    Top = 186
    ParamData = <
      item
        Name = 'PTODATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45544d
      end>
    object qryBandSummaryDepartment: TStringField
      FieldName = 'Department'
      Origin = 'Department'
      ReadOnly = True
      Required = True
      Size = 50
    end
    object qryBandSummaryIncludeInAvailable: TBooleanField
      FieldName = 'IncludeInAvailable'
      Origin = 'IncludeInAvailable'
    end
    object qryBandSummaryWorkLoad: TFloatField
      FieldName = 'WorkLoad'
      Origin = 'WorkLoad'
      ReadOnly = True
    end
    object qryBandSummaryAvailable: TIntegerField
      FieldName = 'Available'
      Origin = 'Available'
    end
    object qryBandSummaryDeptColumnName: TStringField
      FieldName = 'DeptColumnName'
      Origin = 'DeptColumnName'
      ReadOnly = True
      Size = 6
    end
    object qryBandSummaryDiff: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'Diff'
    end
  end
  object dsBandSummary: TDataSource
    DataSet = qryBandSummary
    Left = 452
    Top = 242
  end
  object updCancelTimeOff: TFDCommand
    Connection = dmShopStaffing.conMPCS
    CommandText.Strings = (
      'DECLARE @EMPID INT =  :EmployeeID'
      'DECLARE @DATE DATETIME = :PTODate'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'UPDATE Employee_PTO '
      #9'SET PTODate = NULL'
      #9',Callin = 0'
      #9',Partial = 0 '
      
        '        ,Comments = '#39'PTO Cancelled By '#39'+ @USERID + '#39' '#39'+CAST(GETD' +
        'ATE() AS VARCHAR(20))'
      'WHERE EmployeeID = @EMPID '
      #9'AND PTODate = @DATE')
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTODATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 316
    Top = 154
  end
  object qryWorkLoadBodies: TFDQuery
    Connection = dmShopStaffing.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :Date'
      '--SELECT SUM(SS.ActualBodies) AS AdjustedTeamMembers'
      '--FROM SaveSchedule SS'
      
        '--'#9'LEFT OUTER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = SS' +
        '.TaskID'
      '--WHERE CAST(SS.ScheduledDate AS DATE) = CAST(@DATE AS DATE)'
      '--'#9'AND MRL.Sort_Dept <> '#39'01 - Engineering'#39
      ''
      'SELECT SUM([WorkLoad]) AS AdjustedTeamMembers'
      'FROM'
      #9'(SELECT '
      #9#9'CASE '
      #9#9#9'WHEN WL.Department ='#39'Finishing Swing Shift'#39' THEN '#39'Finishing'#39' '
      #9#9#9'WHEN WL.Department ='#39'Moulding & Maintenance'#39' THEN '#39'Molding'#39
      #9#9'ELSE WL.Department END AS Department'
      #9#9',WL.IncludeInAvailable'
      
        #9#9',CASE WHEN CAST(@DATE AS DATE) = CAST(GETDATE() AS DATE) THEN ' +
        'WL.Calc ELSE WL.ActualBodies END AS [WorkLoad]'
      #9#9',AV.Available AS Available'
      
        '  '#9#9',AV.Available - (CASE WHEN CAST(@DATE AS DATE) = CAST(GETDAT' +
        'E() AS DATE) THEN WL.Calc ELSE WL.ActualBodies END) AS TheDiff'#9
      #9'FROM'
      #9'('
      #9#9'SELECT'
      #9#9#9' D.Department'
      #9#9#9',CAST(D.IncludeInAvailable AS BIT) IncludeInAvailable'
      
        #9#9#9',ROUND((SELECT SUM(ActualBodies) AS ActualBodies FROM Mfg_Wor' +
        'kload WHERE Schedule = '#39'(00) Today'#39' AND Department = D.Departmen' +
        't GROUP BY Department),0) AS Calc'
      #9#9#9',(SUM(CASE '
      
        #9#9#9#9'WHEN MTQ.RemainingQty <> 0 AND MRL.Baseline_UnitsPerHour <> ' +
        '0 AND CB.EmpTaskHours <> 0 THEN MTQ.RemainingQty / MRL.Baseline_' +
        'UnitsPerHour / TD.ProductivityPercent / CB.EmpTaskHours'
      #9#9#9' ELSE 0'
      #9#9#9' END)) AS ActualBodies'
      #9#9'FROM Training_Department D'
      
        #9#9#9'LEFT OUTER JOIN dbo.Manuf_Reference_Labor AS MRL ON D.Sort_De' +
        'pt = MRL.Sort_Dept'
      
        #9#9#9'LEFT OUTER JOIN dbo.SaveSchedule AS MTQ ON MTQ.TaskID = MRL.L' +
        'aborID AND (CAST(MTQ.ScheduledDate AS DATE) = CAST(@DATE AS DATE' +
        '))'
      
        #9#9#9'LEFT OUTER JOIN Calendar AS CB ON CAST(CB.CalendarDays AS DAT' +
        'E) = CAST(@DATE AS DATE)'
      
        #9#9#9'LEFT OUTER JOIN dbo.Manuf_Task_Department AS TD ON TD.TaskDep' +
        'artmentID = MRL.TaskDepartmentID'
      
        #9#9'WHERE D.Department <> '#39'Finishing Swing Shift'#39' AND D.Department' +
        ' <> '#39'Engineering'#39' '
      #9#9'GROUP BY '
      #9#9#9'D.Department'
      #9#9#9',D.IncludeInAvailable'
      #9#9') WL'
      #9'LEFT OUTER JOIN'
      #9#9'('
      #9'SELECT '
      #9#9'CASE WHEN E.Dept ='#39'Finishing Swing Shift'#39' THEN '#39'Finishing'#39' '
      #9#9#9'WHEN E.Dept = '#39'Milling - Swing'#39' THEN '#39'Milling'#39
      #9#9#9'WHEN E.Dept = '#39'Storage - Swing'#39' THEN '#39'Storage'#39' '
      #9#9#9'ELSE E.Dept END AS Department'
      #9#9',COUNT(E.EmployeeID) AS Available'
      #9'FROM vTraining_Employees E'
      
        #9#9'LEFT OUTER JOIN Employee_PTO PTO ON PTO.EmployeeID = E.Employe' +
        'eID AND CONVERT(VARCHAR(10),PTO.PTODate,120) = CONVERT(VARCHAR(1' +
        '0),@DATE,120)  AND ISNULL(PTO.Partial,0) = 0'
      
        #9#9'LEFT OUTER JOIN HR.dbo.vEmployeeList EL ON EL.BadgeNumber = E.' +
        'BadgeNumber'
      #9'WHERE E.TermDate IS NULL AND ISNUMERIC(LEFT(E.SubDept,2)) = 1'
      #9#9'AND ISNULL(E.Position,'#39#39') NOT LIKE '#39'%Manager%'#39' '
      
        #9#9'AND (E.TermDate IS NULL OR CONVERT(VARCHAR(10),E.TermDate,120)' +
        ' >= CONVERT(VARCHAR(10),DATEADD(dd,-7,@DATE),120))'
      #9#9'AND E.FullName IS NOT NULL '
      ' '#9#9'AND PTO.ID IS NULL'
      #9#9'AND EL.Department <> '#39'Maintenance'#39'         '
      
        #9'GROUP BY CASE WHEN E.Dept ='#39'Finishing Swing Shift'#39' THEN '#39'Finish' +
        'ing'#39' '
      #9#9#9'WHEN E.Dept = '#39'Milling - Swing'#39' THEN '#39'Milling'#39
      #9#9#9'WHEN E.Dept = '#39'Storage - Swing'#39' THEN '#39'Storage'#39' '
      #9#9#9'ELSE E.Dept END'
      #9') AV ON AV.Department = WL.Department) SB'
      '')
    Left = 161
    Top = 282
    ParamData = <
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46057d
      end>
  end
  object dxPrinter: TdxComponentPrinter
    CurrentLink = dxPrinterLink1
    Version = 0
    Left = 240
    Top = 296
    PixelsPerInch = 96
    object dxPrinterLink1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 5
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 300
      PrinterPage.Margins.Right = 300
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 14000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
end
