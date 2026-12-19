object frmPOsNeedingQtys: TfrmPOsNeedingQtys
  Left = 0
  Top = 0
  Caption = 'POs Needing Qtys'
  ClientHeight = 508
  ClientWidth = 840
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 840
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 822
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 172
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmOptions.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdNeeded
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetGrid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdNeeded
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdNeeded
      end
      object btnExpandAll: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdNeeded
      end
      object ToolButton1: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 9
        Style = tbsSeparator
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 840
    Height = 467
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'POs Needing Qty'#39's'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 822
    object grdNeeded: TcxGrid
      Left = 1
      Top = 24
      Width = 832
      Height = 436
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 814
      object tvNeeded: TcxGridDBTableView
        OnDblClick = tvNeededDblClick
        OnEditing = tvNeededEditing
        DataController.DataSource = dsNeeded
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvNeededJobNumPart
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvNeededJobNumPart
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        OnCustomDrawColumnHeader = tvNeededCustomDrawColumnHeader
        object tvNeededStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvNeededID: TcxGridDBColumn
          Caption = 'Header ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvNeededJobNumPart: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNumPart'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvNeededBuilder: TcxGridDBColumn
          DataBinding.FieldName = 'Builder'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvNeededProjectName: TcxGridDBColumn
          Caption = 'Project Name'
          DataBinding.FieldName = 'ProjectName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvNeededLotNum: TcxGridDBColumn
          Caption = 'Lot #'
          DataBinding.FieldName = 'Lot_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvNeededPM: TcxGridDBColumn
          Caption = 'Order Processing PM'
          DataBinding.FieldName = 'pd_pctPM'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvNeededGreenFolderCompleted: TcxGridDBColumn
          Caption = 'Green Folder Completed'
          DataBinding.FieldName = 'Green_Folder_Completed'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvNeededPONumber: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'PONumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvNeeded: TcxGridLevel
        GridView = tvNeeded
      end
    end
  end
  object qryNeeded: TADODataSet
    Active = True
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT H.ID'#13#10#9',H.PONumber'#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAS' +
      'T(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+' +
      #39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',C.Name AS Builder'#13#10#9',P.ProjectN' +
      'ame'#13#10#9',JD.Lot_Num'#13#10#9',JD.pd_pctPM'#13#10#9',JD.Green_Folder_Completed'#13#10#9 +
      ',S.Stage'#13#10'FROM POHeaders H'#13#10#9'INNER JOIN vPOStage S ON S.POHeader' +
      'ID = H.ID'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = H.JobID'#13#10#9'LEFT OU' +
      'TER JOIN ProductProjects P ON P.ID = JD.ProjectID'#13#10#9'LEFT OUTER J' +
      'OIN Contractor C ON C.ID = P.BuilderID'#13#10
    Parameters = <>
    Left = 368
    Top = 193
  end
  object dsNeeded: TDataSource
    DataSet = qryNeeded
    Left = 368
    Top = 249
  end
end
