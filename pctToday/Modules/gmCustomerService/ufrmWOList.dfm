object frmWOList: TfrmWOList
  Left = 0
  Top = 0
  Caption = 'Work Orders'
  ClientHeight = 423
  ClientWidth = 790
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object grdWOList: TcxGrid
    Left = 0
    Top = 0
    Width = 790
    Height = 423
    Align = alClient
    TabOrder = 0
    object tvWOList: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsWOList
      DataController.KeyFieldNames = 'wonum'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvWOListwonum
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      Styles.ContentOdd = dmWorkorder.cxStyle1
      object tvWOListwoJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'woJobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvWOListwonum: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvWOListwodescription: TcxGridDBColumn
        Caption = 'Description'
        DataBinding.FieldName = 'wodescription'
        Width = 323
      end
      object tvWOListwocomments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'wocomments'
        Width = 369
      end
    end
    object lvWOList: TcxGridLevel
      GridView = tvWOList
    end
  end
  object qryWOList: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'SELECT woJobID, wonum, wodescriptio' +
      'n, wocomments FROM workorder WHERE woJobID = @JOBID'#13#10'UNION ALL'#13#10 +
      'SELECT JobID, ID AS woNum, Missing_Comments, WO_Comments FROM Wo' +
      'rkorders WHERE JobID = @JOBID'#13#10'ORDER BY wonum'#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 401659
      end>
    Left = 448
    Top = 160
  end
  object dsWOList: TDataSource
    DataSet = qryWOList
    Left = 448
    Top = 224
  end
end
