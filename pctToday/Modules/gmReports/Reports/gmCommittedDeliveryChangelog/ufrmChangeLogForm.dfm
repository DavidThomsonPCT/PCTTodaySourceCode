object frmChangeLogForm: TfrmChangeLogForm
  Left = 843
  Top = 219
  Caption = 'Change Log Data Entry Form'
  ClientHeight = 615
  ClientWidth = 988
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 988
    Height = 74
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
    TabOrder = 1
    ExplicitWidth = 756
    object edContractor: TcxDBTextEdit
      Left = 110
      Top = 44
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object lblJobnum: TcxLabel
      Left = 72
      Top = 21
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 110
      Top = 20
      TabStop = False
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 102
    end
    object lblPart: TcxLabel
      Left = 243
      Top = 21
      Caption = 'Part'
    end
    object edPart: TcxDBTextEdit
      Left = 274
      Top = 20
      TabStop = False
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 36
    end
    object lblSalesRep: TcxLabel
      Left = 721
      Top = 21
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblContractor: TcxLabel
      Left = 43
      Top = 45
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 372
      Top = 21
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 435
      Top = 20
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 214
    end
    object lblJobLocation: TcxLabel
      Left = 355
      Top = 45
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 435
      Top = 44
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 214
    end
    object edSalesRep: TcxDBTextEdit
      Left = 780
      Top = 20
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 46
    end
    object lblLFSizeFinal: TcxLabel
      Left = 707
      Top = 45
      Caption = 'LF Size Final'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edLFSizeFinal: TcxDBTextEdit
      Left = 780
      Top = 44
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 46
    end
  end
  object pnlDates: TJvCaptionPanel
    Left = 0
    Top = 115
    Width = 988
    Height = 500
    Align = alClient
    Buttons = []
    Caption = 'Date Change Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 756
    object grdDetails: TcxGrid
      Left = 1
      Top = 24
      Width = 980
      Height = 469
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 748
      object tvDetails: TcxGridDBTableView
        OnKeyDown = tvDetailsKeyDown
        OnMouseDown = tvDetailsMouseDown
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvDetailsCanFocusRecord
        OnEditing = tvDetailsEditing
        OnEditKeyDown = tvDetailsEditKeyDown
        DataController.DataSource = dmCommittedDeliveryChangeLog.dsMaster
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        DateTimeHandling.Grouping = dtgByDate
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = frmCommittedDeliveryChangeLog.styOddRow
        OnColumnHeaderClick = tvDetailsColumnHeaderClick
        object tvDetailsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvDetailsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvDetailsLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object tvDetailsLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvDetailsContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsSiteReady: TcxGridDBColumn
          Caption = 'Site Ready'
          DataBinding.FieldName = 'SiteReady'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.OnValidate = tvDetailsSiteReadyPropertiesValidate
          OnGetDataText = tvDetailsSiteReadyGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsMfgStart: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'MfgStart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.OnValidate = tvDetailsMfgStartPropertiesValidate
          OnGetDataText = tvDetailsMfgStartGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsCommittedDelivery: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'CommittedDelivery'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = tvDetailsCommittedDeliveryPropertiesValidate
          OnGetDataText = tvDetailsCommittedDeliveryGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsPlannedInstall: TcxGridDBColumn
          Caption = 'Planned Install'
          DataBinding.FieldName = 'PlannedInstall'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = tvDetailsPlannedInstallPropertiesValidate
          OnGetDataText = tvDetailsPlannedInstallGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsComment: TcxGridDBColumn
          Caption = 'Date Change Comments'
          DataBinding.FieldName = 'Comment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 455
        end
      end
      object lvDetails: TcxGridLevel
        GridView = tvDetails
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 988
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 756
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 95
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCommittedDeliveryChangeLog.imgLstButtonGlyphs
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Width = 9
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 9
        Top = 0
        Caption = 'btnPost'
        Enabled = False
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPostClick
      end
      object btnCancel: TToolButton
        Left = 48
        Top = 0
        Caption = 'btnCancel'
        Enabled = False
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCancelClick
      end
      object ToolButton4: TToolButton
        Left = 87
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 14
        Style = tbsSeparator
      end
    end
    object cbCalc: TcxCheckBox
      Left = 119
      Top = 9
      Caption = 'Calculate from Site Ready'
      ParentBackground = False
      ParentColor = False
      Properties.Alignment = taLeftJustify
      Style.Color = clBtnFace
      Style.TransparentBorder = False
      TabOrder = 1
    end
  end
  object datJobInfo: TADODataSet
    Connection = dmCommittedDeliveryChangeLog.dbMPCS
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Contra' +
      'ctorID'#13#10#9',C.Name as Contractor'#13#10#9',JD.Job_Location'#13#10#9',JD.Sales_In' +
      'itial'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Pl' +
      'anned_Install_Date'#13#10#9',JD.Site_Ready_Date'#13#10#9',JD.Mfg_Start'#13#10'FROM P' +
      'CJobData JD'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.Contract' +
      'orID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 560
    Top = 275
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 560
    Top = 331
  end
end
