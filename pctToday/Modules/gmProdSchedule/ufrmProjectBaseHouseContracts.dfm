object frmProjectBaseHouseContracts: TfrmProjectBaseHouseContracts
  Left = 0
  Top = 0
  Caption = 'Base House'
  ClientHeight = 718
  ClientWidth = 1281
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 15
  object pnlProjectInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1281
    Height = 89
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
    object Label1: TLabel
      Left = 41
      Top = 27
      Width = 37
      Height = 15
      Alignment = taRightJustify
      Caption = 'Builder'
    end
    object Label2: TLabel
      Left = 6
      Top = 56
      Width = 72
      Height = 15
      Alignment = taRightJustify
      Caption = 'Project Name'
    end
    object Label3: TLabel
      Left = 337
      Top = 56
      Width = 93
      Height = 15
      Alignment = taRightJustify
      Caption = 'Martketing Name'
    end
    object edtBuilderName: TcxDBTextEdit
      Left = 84
      Top = 24
      DataBinding.DataField = 'BuilderName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtProjectName: TcxDBTextEdit
      Left = 84
      Top = 53
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtMarketingName: TcxDBTextEdit
      Left = 436
      Top = 53
      DataBinding.DataField = 'MarketingName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
  end
  object pnlBaseHouseInfo: TJvCaptionPanel
    Left = 0
    Top = 130
    Width = 1281
    Height = 588
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Base House Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdAmendments: TcxGrid
      Left = 1
      Top = 24
      Width = 1273
      Height = 557
      Align = alClient
      TabOrder = 0
      object tvContractAddendum: TcxGridDBTableView
        OnDblClick = tvContractAddendumDblClick
        OnEditing = tvContractAddendumEditing
        DataController.DataSource = dsContractAddendum
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvContractAddendumPlan
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
        object tvContractAddendumSortOrder: TcxGridDBColumn
          Caption = 'Plan Sort Order'
          DataBinding.FieldName = 'SortOrder'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 55
        end
        object tvContractAddendumID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvContractAddendumProjectID: TcxGridDBColumn
          Caption = 'Project ID'
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvContractAddendumPlanID: TcxGridDBColumn
          Caption = 'Plan ID'
          DataBinding.FieldName = 'PlanID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvContractAddendumContractAddendumID: TcxGridDBColumn
          Caption = 'Base House Contract ID'
          DataBinding.FieldName = 'ContractAddendumID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvContractAddendumPlan: TcxGridDBColumn
          DataBinding.FieldName = 'Plan'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvContractAddendumPlanName: TcxGridDBColumn
          Caption = 'Plan Name'
          DataBinding.FieldName = 'PlanName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvContractAddendumAddendum: TcxGridDBColumn
          Caption = 'Version'
          DataBinding.FieldName = 'Addendum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvContractAddendumOldAmount: TcxGridDBColumn
          Caption = 'Old Base House Amount'
          DataBinding.FieldName = 'OldAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvContractAddendumNetChange: TcxGridDBColumn
          Caption = 'Net Change'
          DataBinding.FieldName = 'NetChange'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvContractAddendumBaseHouseAmount: TcxGridDBColumn
          Caption = 'New Base House Amount'
          DataBinding.FieldName = 'BaseHouseAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvContractAddendumPCOStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'PCOStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvContractAddendumOCIPAmount: TcxGridDBColumn
          Caption = 'OCIP Deduct Amount'
          DataBinding.FieldName = 'OCIPAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvContractAddendumVersionComments: TcxGridDBColumn
          Caption = 'Base House Contract Comments'
          DataBinding.FieldName = 'VersionComments'
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvContractAddendumNotes: TcxGridDBColumn
          Caption = 'Status Notes'
          DataBinding.FieldName = 'StatusNotes'
          HeaderAlignmentHorz = taCenter
          Width = 515
        end
        object tvContractAddendumLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvContractAddendumLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvContractAddendumCancelledDate: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'CancelledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvContractAddendumCOID: TcxGridDBColumn
          Caption = 'CO. ID'
          DataBinding.FieldName = 'COID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvContractAddendumCOVersion: TcxGridDBColumn
          Caption = 'CO. Version'
          DataBinding.FieldName = 'COVersion'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvContractAddendumCOCancelledDate: TcxGridDBColumn
          Caption = 'CO. Cancelled Date'
          DataBinding.FieldName = 'COCancelledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
      end
      object lvContractAddendum: TcxGridLevel
        Caption = 'Base House Contract'
        GridView = tvContractAddendum
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1281
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 1279
      Height = 39
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentColor = False
      TabOrder = 0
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
        GridLink = grdAmendments
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAmendments
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 94
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAmendments
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 133
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAmendments
      end
      object ToolButton4: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 180
        Top = 0
        Caption = 'New Base House'
        ImageIndex = 35
        OnClick = btnNewClick
      end
    end
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 104
    Top = 264
  end
  object qryContractAddendum: TFDQuery
    Tag = 1
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'SELECT'
      #9'PPA.ID'
      #9',PPA.ProjectID'
      #9',PPA.PlanID'
      #9',PPA.ContractAddendumID'
      #9',PPA.Notes'
      #9',PPA.LoggedBy'
      #9',PPA.LoggedDate'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PA.Addendum'
      #9',(SELECT PPA1.BaseHouseAmount '
      #9'  FROM ProjectPlansContractAddendum PPA1'
      
        #9#9'INNER JOIN ProjectContractAddendum PA1 ON PA1.ProjectID = PPA1' +
        '.ProjectID AND PA1.ID = PPA1.ContractAddendumID'
      
        #9'  WHERE PPA1.ProjectID = PPA.ProjectID AND PPA1.PlanID = PPA.Pl' +
        'anID AND PA1.Addendum = (PA.Addendum - 1)) AS OldAmount'
      #9',PPA.BaseHouseAmount'
      #9',PPA.OCIPAmount'
      ' '#9',PPA.BaseHouseAmount - '
      #9#9'(SELECT PPA1.BaseHouseAmount '
      #9#9'  FROM ProjectPlansContractAddendum PPA1'
      
        #9#9#9'INNER JOIN ProjectContractAddendum PA1 ON PA1.ProjectID = PPA' +
        '1.ProjectID AND PA1.ID = PPA1.ContractAddendumID'
      
        #9#9'  WHERE PPA1.ProjectID = PPA.ProjectID AND PPA1.PlanID = PPA.P' +
        'lanID AND PA1.Addendum = (PA.Addendum - 1))'
      #9' AS NetChange'
      #9',PPA.CancelledDate'
      
        #9',FORMAT(PA.[Addendum],'#39'00'#39')+'#39'- '#39'+ISNULL(PA.Comments,'#39#39') AS Vers' +
        'ionComments'
      #9',PP.SortOrder'
      #9',S.Description AS PCOStatus'
      #9',L.Notes AS StatusNotes'
      #9',CO.ID AS COID'
      #9',CO.Version AS COVersion'
      #9',CO.CancelledDate AS COCancelledDate'
      'FROM ProjectPlansContractAddendum PPA'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9'INNER JOIN ProjectContractAddendum PA ON PA.ProjectID = PPA.Pro' +
        'jectID AND PA.ID = PPA.ContractAddendumID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ID'
      #9#9#9',PlansContractAddendumID'
      #9#9#9',PCOStatusID'
      #9#9#9',Notes'
      #9#9'FROM ChangeLog_ProjectPlansContractAddendum AS LF1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ChangeLog_ProjectPlansContractAddendum AS LF2'
      
        #9#9#9#9#9'WHERE (LF2.PlansContractAddendumID = LF1.PlansContractAdden' +
        'dumID)'
      #9#9#9#9#9'GROUP BY PlansContractAddendumID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS L ON L.PlansContractAddendumID = PPA.ID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = L.PCOStatusID'
      #9'LEFT OUTER JOIN ChangeOrders CO ON CO.ID = PA.ChangeOrderID'
      'WHERE PPA.ProjectID = @PROJECTID '
      #9)
    Left = 232
    Top = 291
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsContractAddendum: TDataSource
    DataSet = qryContractAddendum
    Left = 264
    Top = 291
  end
  object qryProjectInfo: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectName'
      #9',C.Name AS BuilderName'
      #9',P.MarketingName'
      'FROM ProductProjects P'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE P.ID = :ProjectID')
    Left = 72
    Top = 265
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 29
      end>
  end
end
