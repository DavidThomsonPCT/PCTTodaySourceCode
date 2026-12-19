object frmUploadJobPictures: TfrmUploadJobPictures
  Left = 1364
  Top = 141
  Caption = 'Upload Job Pictures'
  ClientHeight = 472
  ClientWidth = 1048
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 21
    Width = 4
    Height = 386
    Hint = 'Resize...'
    ResizeStyle = rsUpdate
    ExplicitLeft = 283
    ExplicitHeight = 387
  end
  object lbFilesToTransfer: TListBox
    Left = 356
    Top = 226
    Width = 381
    Height = 227
    ItemHeight = 13
    TabOrder = 0
  end
  object pnlFooter: TPanel
    Left = 0
    Top = 407
    Width = 1048
    Height = 41
    Align = alBottom
    TabOrder = 3
    DesignSize = (
      1048
      41)
    object btnCopyPictures: TBitBtn
      Left = 894
      Top = 10
      Width = 135
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = '&Copy Pictures'
      Enabled = False
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF003333330B7FFF
        FFB0333333777F3333773333330B7FFFFFB0333333777F3333773333330B7FFF
        FFB0333333777F3333773333330B7FFFFFB03FFFFF777FFFFF77000000000077
        007077777777777777770FFFFFFFF00077B07F33333337FFFF770FFFFFFFF000
        7BB07F3FF3FFF77FF7770F00F000F00090077F77377737777F770FFFFFFFF039
        99337F3FFFF3F7F777FF0F0000F0F09999937F7777373777777F0FFFFFFFF999
        99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
        99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
        93337FFFF7737777733300000033333333337777773333333333}
      NumGlyphs = 2
      TabOrder = 0
      OnClick = btnCopyPicturesClick
    end
    object btnSelectPictures: TBitBtn
      Left = 140
      Top = 8
      Width = 127
      Height = 25
      Caption = '&Select Pictures'
      Enabled = False
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00550000000005
        555555777777777FF5555500000000805555557777777777FF555550BBBBB008
        05555557F5FFF7777FF55550B000B030805555F7F777F7F777F550000000B033
        005557777777F7F5775550BBBBB00033055557F5FFF777F57F5550B000B08033
        055557F77757F7F57F5550BBBBB08033055557F55557F7F57F5550BBBBB00033
        055557FFFFF777F57F5550000000703305555777777757F57F555550FFF77033
        05555557FFFFF7FF7F55550000000003055555777777777F7F55550777777700
        05555575FF5555777F55555003B3B3B00555555775FF55577FF55555500B3B3B
        005555555775FFFF77F555555570000000555555555777777755}
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnSelectPicturesClick
    end
  end
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 1048
    Height = 21
    Align = alTop
    TabOrder = 1
    object lblInstruct: TLabel
      Left = 8
      Top = 4
      Width = 76
      Height = 13
      Caption = 'Select source...'
    end
    object Label1: TLabel
      Left = 298
      Top = 4
      Width = 111
      Height = 13
      Caption = 'Select files to upload...'
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 448
    Width = 1048
    Height = 24
    Panels = <
      item
        Width = 50
      end>
  end
  object JvOpenDialog1: TJvOpenDialog
    Filter = 
      'Picture Files|*.JPG|Word Files|*.DOC|Excel Files|*.XLS|Adobe Fil' +
      'es|*.PDF|All pertinent files...|*.jpg;*.doc;*.xls;*.pdf'
    FilterIndex = 5
    InitialDir = 'C:\Documents and Settings\Dennis Dean\my documents\My Pictures'
    Options = [ofAllowMultiSelect, ofPathMustExist, ofFileMustExist, ofShareAware, ofEnableSizing]
    Title = 'Select Pictures to copy...'
    Height = 447
    UseUserSize = True
    Width = 563
    Left = 688
    Top = 304
  end
end
