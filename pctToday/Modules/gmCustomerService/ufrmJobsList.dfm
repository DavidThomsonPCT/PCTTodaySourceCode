object frmJobsList: TfrmJobsList
  Left = 0
  Top = 0
  Caption = 'Job Info'
  ClientHeight = 486
  ClientWidth = 1163
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1163
    Height = 57
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 24
      Top = 24
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 56
    end
    object edtJobNum: TcxDBTextEdit
      Left = 62
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 75
    end
    object cxLabel2: TcxLabel
      Left = 155
      Top = 24
      Caption = 'Sales Rep'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 208
    end
    object edtSalesInitial: TcxDBTextEdit
      Left = 214
      Top = 23
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 59
    end
    object cxLabel3: TcxLabel
      Left = 295
      Top = 24
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 352
    end
    object edtJobName: TcxDBTextEdit
      Left = 358
      Top = 23
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 200
    end
    object cxLabel4: TcxLabel
      Left = 583
      Top = 24
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 640
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 646
      Top = 23
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
    object cxLabel5: TcxLabel
      Left = 875
      Top = 24
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 936
    end
    object edtContractor: TcxDBTextEdit
      Left = 942
      Top = 23
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 200
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 57
    Width = 1163
    Height = 429
    Align = alClient
    TabOrder = 1
    object grdList: TcxGrid
      Left = 1
      Top = 1
      Width = 1161
      Height = 427
      Align = alClient
      TabOrder = 0
      object tvList: TcxGridDBTableView
        OnCellClick = tvListCellClick
        OnEditing = tvListEditing
        DataController.DataSource = dsJobsList
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvListJobNum
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmWorkorder.styOdd
        OnCustomDrawColumnHeader = tvListCustomDrawColumnHeader
        object tvListID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvListJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvListJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvListPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvListwonum: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'wonum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvListwoclass: TcxGridDBColumn
          Caption = 'Class'
          DataBinding.FieldName = 'woclass'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvListStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvListwocomments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'wocomments'
          HeaderAlignmentHorz = taCenter
          Width = 450
        end
        object tvListRequest_Turned_In: TcxGridDBColumn
          Caption = 'Request Turned In'
          DataBinding.FieldName = 'Request_Turned_In'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvListwoapptdate: TcxGridDBColumn
          Caption = 'Appointment Date'
          DataBinding.FieldName = 'woapptdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvListwoappt_loggedindate: TcxGridDBColumn
          Caption = 'Score Date'
          DataBinding.FieldName = 'woappt_loggedindate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
      end
      object lvList: TcxGridLevel
        GridView = tvList
      end
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Job_Name'#13#10#9',' +
      'JD.Job_Location'#13#10#9',C.Name AS Contractor'#13#10'FROM PCJobData JD'#13#10#9'LEF' +
      'T OUTER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10'WHERE JD.ID' +
      ' = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 472
    Top = 96
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 528
    Top = 96
  end
  object qryJobsList: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'WO.ID'#13#10#9',WO.wonum'#13#10#9',JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD' +
      '.Part'#13#10#9',WO.woclass'#13#10#9',WO.Stage'#13#10#9',WO.wocomments'#13#10#9',WO.Request_T' +
      'urned_In'#13#10#9',WO.woapptdate'#13#10#9',WO.woappt_loggedindate'#13#10'FROM workor' +
      'der WO'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = WO.woJobID'#13#10'WHERE WO' +
      '.JobNum = :JobNum'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 200
    Top = 128
  end
  object dsJobsList: TDataSource
    DataSet = qryJobsList
    Left = 240
    Top = 128
  end
end
