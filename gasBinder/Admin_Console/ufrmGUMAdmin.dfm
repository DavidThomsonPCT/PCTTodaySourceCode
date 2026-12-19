object frmGUMAdmin: TfrmGUMAdmin
  Left = 904
  Top = 270
  Caption = 'gasGUM Admin Console'
  ClientHeight = 350
  ClientWidth = 1061
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object gbDestination: TGroupBox
    Left = 0
    Top = 290
    Width = 1061
    Height = 60
    Align = alBottom
    Caption = 'Select Destination Folder'
    Color = clBtnFace
    ParentBackground = False
    ParentColor = False
    TabOrder = 1
    object cbDestination: TcxComboBox
      Left = 13
      Top = 21
      Hint = 'Select a destination for the file group'
      ParentShowHint = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.DropDownRows = 10
      Properties.DropDownSizeable = True
      Properties.Items.Strings = (
        '\\pctshare\pcti$'
        '\\pctshare\pcti$\Applications'
        '\\pctshare\pcti$\Applications\PctToday'
        '\\pctshare\pcti$\Applications\PctToday\Modules'
        '\\pctShare\pcti$\Testing\Applications'
        '\\pctShare\pcti$\Testing\Applications\pctToday'
        '\\pctShare\pcti$\Testing\Applications\pctToday\Modules')
      ShowHint = True
      TabOrder = 0
      Width = 297
    end
    object btnDeployNewVersion: TcxButton
      Left = 499
      Top = 19
      Width = 115
      Height = 25
      Caption = 'Deploy Files'
      LookAndFeel.Kind = lfOffice11
      TabOrder = 1
      OnClick = btnDeployNewVersionClick
    end
    object cbxDeployToStaging: TcxCheckBox
      Left = 664
      Top = 21
      Hint = 'Enable this to bypass gasBinder versioning '
      Caption = 'Copy for Testing'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      Visible = False
    end
    object cbDeployToPleasanton: TCheckBox
      Left = 328
      Top = 23
      Width = 121
      Height = 17
      Caption = 'Deploy to Pleasanton'
      Checked = True
      State = cbChecked
      TabOrder = 3
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 1061
    Height = 290
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = tsPromote
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 286
    ClientRectLeft = 4
    ClientRectRight = 1057
    ClientRectTop = 24
    object tsPromote: TcxTabSheet
      Caption = 'tsPromote'
      ImageIndex = 0
      object pnlSelectFile: TPanel
        Left = 0
        Top = 0
        Width = 537
        Height = 262
        Align = alLeft
        ParentBackground = False
        TabOrder = 0
        DesignSize = (
          537
          262)
        object GroupBox1: TGroupBox
          Left = 4
          Top = 1
          Width = 528
          Height = 252
          Anchors = [akLeft, akTop, akRight, akBottom]
          Caption = 'Source'
          TabOrder = 0
          object Panel1: TPanel
            Left = 2
            Top = 15
            Width = 524
            Height = 30
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            object JvDirectoryEdit1: TJvDirectoryEdit
              Left = 13
              Top = 5
              Width = 369
              Height = 21
              OnAfterDialog = JvDirectoryEdit1AfterDialog
              TabOrder = 0
              Text = 'JvDirectoryEdit1'
            end
          end
        end
      end
      object pnlDragDrop: TPanel
        Left = 537
        Top = 0
        Width = 516
        Height = 262
        Align = alClient
        Caption = 'pnlVersions'
        TabOrder = 1
        object gbFileList: TGroupBox
          Left = 1
          Top = 1
          Width = 514
          Height = 260
          Align = alClient
          Caption = 'New Version to Deploy'
          Color = clBtnFace
          ParentBackground = False
          ParentColor = False
          TabOrder = 0
          object lbFileList: TListBox
            Left = 2
            Top = 15
            Width = 510
            Height = 130
            Hint = 'Drag '#39#39'n Drop your files to deploy here'
            Align = alTop
            ItemHeight = 13
            MultiSelect = True
            ParentShowHint = False
            PopupMenu = popFileList
            ShowHint = True
            TabOrder = 0
            OnDragDrop = lbFileListDragDrop
            OnDragOver = lbFileListDragOver
          end
          object gbPreviousVersions: TGroupBox
            Left = 2
            Top = 145
            Width = 510
            Height = 113
            Align = alClient
            Caption = 'Previous Versions'
            Color = clBtnFace
            ParentBackground = False
            ParentColor = False
            TabOrder = 1
            object cbPreviousVersions: TcxComboBox
              Left = 198
              Top = 43
              Properties.DropDownListStyle = lsEditFixedList
              Properties.Sorted = True
              Properties.OnEditValueChanged = cbPreviousVersionsClick
              TabOrder = 0
              OnClick = cbPreviousVersionsClick
              Width = 121
            end
            object btnRevert: TcxButton
              Left = 190
              Top = 70
              Width = 137
              Height = 26
              Caption = 'Revert to Selected Version'
              Enabled = False
              LookAndFeel.Kind = lfOffice11
              TabOrder = 1
              OnClick = btnRevertClick
            end
            object cbApplications: TcxComboBox
              Left = 154
              Top = 16
              Properties.DropDownListStyle = lsEditFixedList
              Properties.Sorted = True
              TabOrder = 2
              OnClick = cbApplicationsClick
              Width = 209
            end
            object lblSelectApplication: TcxLabel
              Left = 56
              Top = 17
              Caption = 'Select Application:'
              TabOrder = 3
            end
            object lblSelectVersion: TcxLabel
              Left = 117
              Top = 44
              Caption = 'Select Version:'
              TabOrder = 4
            end
          end
        end
      end
    end
    object tsOutOfDate: TcxTabSheet
      Caption = 'tsOutOfDate'
      ImageIndex = 1
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object grd: TcxGrid
        Left = 0
        Top = 41
        Width = 1053
        Height = 221
        Align = alClient
        TabOrder = 0
        object tv: TcxGridDBTableView
          DataController.DataSource = dsDPR
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvPASPathName
            end>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          Styles.ContentOdd = styOdd
          Styles.Header = sytHeader
          object tvDelphiXE: TcxGridDBColumn
            Caption = 'XE'
            DataBinding.FieldName = 'DelphiXE'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.NullStyle = nssUnchecked
            HeaderAlignmentHorz = taCenter
            Width = 38
          end
          object tvDPRPathName: TcxGridDBColumn
            Caption = 'DPR Path & Name'
            DataBinding.FieldName = 'DPRPathName'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            Width = 250
          end
          object tvPASPathName: TcxGridDBColumn
            Caption = 'PAS Path & Name'
            DataBinding.FieldName = 'PASPathName'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 384
          end
          object tvDPRName: TcxGridDBColumn
            Caption = 'DPR Name'
            DataBinding.FieldName = 'DPRName'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 172
          end
          object tvPASName: TcxGridDBColumn
            Caption = 'PAS Name'
            DataBinding.FieldName = 'PASName'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 154
          end
          object tvModifiedDate: TcxGridDBColumn
            Caption = 'Your Modified Date'
            DataBinding.FieldName = 'ModifiedDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnNow, btnToday]
            Properties.Kind = ckDateTime
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvModifiedDateStylesGetContentStyle
            Width = 150
          end
          object tvSQLModDate: TcxGridDBColumn
            Caption = 'gasBinder Modified Date'
            DataBinding.FieldName = 'SQLModDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnNow, btnToday]
            Properties.Kind = ckDateTime
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvOutOfDate: TcxGridDBColumn
            Caption = 'Out Of Date'
            DataBinding.FieldName = 'OutOfDate'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.NullStyle = nssUnchecked
            Visible = False
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soDescending
          end
        end
        object lv: TcxGridLevel
          GridView = tv
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 1053
        Height = 41
        Align = alTop
        TabOrder = 1
        object cbIgnoreOutOfDate: TCheckBox
          Left = 16
          Top = 8
          Width = 65
          Height = 17
          Caption = 'Ignore'
          TabOrder = 0
        end
        object btnUpdateLastModified: TButton
          Left = 920
          Top = 4
          Width = 115
          Height = 25
          Caption = 'Update Last Modified'
          TabOrder = 1
          OnClick = btnUpdateLastModifiedClick
        end
      end
    end
    object tsCopyTime: TcxTabSheet
      Caption = 'tsCopyTime'
      ImageIndex = 2
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object grdTime: TcxGrid
        Left = 0
        Top = 0
        Width = 1053
        Height = 262
        Align = alClient
        TabOrder = 0
        object tvTime: TcxGridDBTableView
          DataController.DataSource = dsFiles
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = styOdd
          object tvTimeRecId: TcxGridDBColumn
            DataBinding.FieldName = 'RecId'
            Visible = False
          end
          object tvTimeFileName: TcxGridDBColumn
            Caption = 'File Name'
            DataBinding.FieldName = 'FileName'
            Width = 456
          end
          object tvTimeFileSize: TcxGridDBColumn
            Caption = 'File Size'
            DataBinding.FieldName = 'FileSize'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Width = 94
          end
          object tvTimeStartTime: TcxGridDBColumn
            Caption = 'Start Time'
            DataBinding.FieldName = 'StartTime'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.Kind = ckDateTime
            HeaderAlignmentHorz = taCenter
          end
          object tvTimeEndTime: TcxGridDBColumn
            Caption = 'End Time'
            DataBinding.FieldName = 'EndTime'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
          end
          object tvTimeSecondsTaken: TcxGridDBColumn
            Caption = 'Seconds Taken'
            DataBinding.FieldName = 'SecondsTaken'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvTimeMinutesTaken: TcxGridDBColumn
            Caption = 'Minutes Taken'
            DataBinding.FieldName = 'MinutesTaken'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
        end
        object lvTime: TcxGridLevel
          GridView = tvTime
        end
      end
    end
  end
  object popFileList: TJvPopupMenu
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 446
    Top = 56
    object mitmClear: TMenuItem
      Caption = 'Clear'
      OnClick = mitmClearClick
    end
    object mitmDeleteSelected: TMenuItem
      Caption = 'Delete Selected'
      OnClick = mitmDeleteSelectedClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Drop1: TMenuItem
      Caption = 'DragDrop'
      OnClick = Drop1Click
    end
  end
  object dlgDestinationBrentwoodFolder: TJvBrowseForFolderDialog
    Directory = '\\PCT-FS1\Users Documents$\Dennis Dean\My Documents\PCT Projects'
    Options = [odOnlyDirectory, odStatusAvailable, odNewDialogStyle]
    RootDirectoryPath = '\\pctshare\pcti$\'
    Title = 'Select Destination Folder'
    Left = 446
    Top = 104
  end
  object FileSearch: TJvSearchFiles
    DirOption = doExcludeSubDirs
    DirParams.MinSize = 0
    DirParams.MaxSize = 0
    FileParams.SearchTypes = [stFileMask]
    FileParams.MinSize = 0
    FileParams.MaxSize = 0
    Left = 446
    Top = 152
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmGASBinder.dbGASBinder
    ProcedureName = 'spSendSQLEmail;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@USER'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@SUBJECT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@HTMLBODY'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@ATTACHMENT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end>
    Left = 444
    Top = 209
  end
  object mDPR: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 88
    Top = 64
    object mDPRDPRPathName: TStringField
      DisplayWidth = 500
      FieldName = 'DPRPathName'
      Size = 500
    end
    object mDPRPASPathName: TStringField
      FieldName = 'PASPathName'
      Size = 500
    end
    object mDPRModifiedDate: TDateTimeField
      FieldName = 'ModifiedDate'
    end
    object mDPRDPRName: TStringField
      FieldName = 'DPRName'
      Size = 500
    end
    object mDPRPASName: TStringField
      FieldName = 'PASName'
      Size = 500
    end
    object mDPRSQLModDate: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'SQLModDate'
    end
    object mDPROutOfDate: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'OutOfDate'
    end
    object mDPRDelphiXE: TBooleanField
      FieldName = 'DelphiXE'
    end
  end
  object dsDPR: TDataSource
    DataSet = mDPR
    Left = 88
    Top = 112
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 88
    Top = 168
    PixelsPerInch = 96
    object styOld: TcxStyle
      AssignedValues = [svColor]
      Color = clRed
    end
    object styNew: TcxStyle
      AssignedValues = [svColor]
      Color = clLime
    end
    object sytHeader: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object styOdd: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
  end
  object adoGetModifiedDate: TADODataSet
    Connection = dmGASBinder.dbGASBinder
    CommandText = 
      'DECLARE @PAS VARCHAR(100) = :PASName'#13#10'DECLARE @DelphiXE BIT = :D' +
      'elphiXE'#13#10#13#10'SELECT PASName, LastModifiedDate, DelphiXE'#13#10'FROM gasL' +
      'astModified'#13#10'WHERE PASName = @PAS AND DelphiXE = @DelphiXE'
    Parameters = <
      item
        Name = 'PASName'
        DataType = ftString
        Size = 100
        Value = Null
      end
      item
        Name = 'DelphiXE'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 88
    Top = 224
  end
  object dlgDestinationPleasantonFolder: TJvBrowseForFolderDialog
    Directory = '\\PCT-FS1\Users Documents$\Dennis Dean\My Documents\PCT Projects'
    Options = [odOnlyDirectory, odStatusAvailable, odNewDialogStyle]
    RootDirectoryPath = '\\pctshare\pcti$\'
    Title = 'Select Destination Folder'
    Left = 230
    Top = 96
  end
  object mFiles: TdxMemData
    Indexes = <>
    SortOptions = []
    OnCalcFields = mFilesCalcFields
    Left = 649
    Top = 81
    object mFilesFileName: TStringField
      FieldName = 'FileName'
      Size = 250
    end
    object mFilesFileSize: TIntegerField
      FieldName = 'FileSize'
    end
    object mFilesStartTime: TDateTimeField
      FieldName = 'StartTime'
    end
    object mFilesEndTime: TDateTimeField
      FieldName = 'EndTime'
    end
    object mFilesSecondsTaken: TStringField
      FieldKind = fkCalculated
      FieldName = 'SecondsTaken'
      Size = 50
      Calculated = True
    end
    object mFilesMinutesTaken: TStringField
      FieldKind = fkCalculated
      FieldName = 'MinutesTaken'
      Size = 50
      Calculated = True
    end
  end
  object dsFiles: TDataSource
    DataSet = mFiles
    Left = 720
    Top = 80
  end
end
