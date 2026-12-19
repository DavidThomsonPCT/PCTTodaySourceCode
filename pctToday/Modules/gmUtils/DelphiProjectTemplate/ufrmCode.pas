unit ufrmCode;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit,
  cxMemo, cxDBEdit, Vcl.ExtCtrls, cxDBLookupComboBox, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, JvExControls, JvEditorCommon, JvEditor,
  JvHLEditor, Vcl.StdCtrls, System.Actions, Vcl.ActnList, Vcl.ToolWin,
  Vcl.ActnMan, Vcl.ActnCtrls, Vcl.PlatformDefaultStyleActnCtrls,
  System.ImageList, Vcl.ImgList, cxImageList, Vcl.ComCtrls, System.UITypes,
  dxUIAClasses, SynEditHighlighter, SynEditCodeFolding, SynHighlighterPas,
  SynEdit, SynDBEdit;

type
  TfrmCode = class(TForm)
    datProjectTemplate: TFDQuery;
    dsProjectTemplate: TDataSource;
    qryProjectType: TFDQuery;
    dsProjectType: TDataSource;
    pnlList: TJvCaptionPanel;
    grdTemplate: TcxGrid;
    tvTemplate: TcxGridDBTableView;
    tvTemplateProjectTypeID: TcxGridDBColumn;
    tvTemplateFileName: TcxGridDBColumn;
    lvTemplate: TcxGridLevel;
    pnlCode: TJvCaptionPanel;
    cxStyleRepository1: TcxStyleRepository;
    styBold: TcxStyle;
    styOdd: TcxStyle;
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    cxImageList: TcxImageList;
    Splitter1: TSplitter;
    StatusBar: TStatusBar;
    seCode: TDBSynEdit;
    SynPasSyn1: TSynPasSyn;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure datProjectTemplateBeforeScroll(DataSet: TDataSet);
    procedure seCodeDblClick(Sender: TObject);
  private
    { Private declarations }
    procedure LaunchBiggerMemo(aMemo: TDBSynEdit);
  public
    { Public declarations }
  end;

var
  frmCode: TfrmCode;

implementation

{$R *.dfm}

uses udmTemplate, ufrmMemo;

procedure TfrmCode.acCancelExecute(Sender: TObject);
begin
  datProjectTemplate.Cancel;
end;

procedure TfrmCode.acNewExecute(Sender: TObject);
begin
  if datProjectTemplate.State in [dsEdit, dsInsert] then datProjectTemplate.Post;
  datProjectTemplate.Insert;
end;

procedure TfrmCode.acSaveExecute(Sender: TObject);
begin
  if datProjectTemplate.State in [dsEdit, dsInsert] then datProjectTemplate.Post;
end;

procedure TfrmCode.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datProjectTemplate.Active and (datProjectTemplate.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmCode.datProjectTemplateBeforeScroll(DataSet: TDataSet);
begin
  if datProjectTemplate.State in [dsInsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datProjectTemplate.Post;
    end;
  end;
end;

procedure TfrmCode.FormShow(Sender: TObject);
begin
  qryProjectType.Close;
  qryProjectType.Open();
  datProjectTemplate.Close;
  datProjectTemplate.Open();
end;

procedure TfrmCode.LaunchBiggerMemo(aMemo: TDBSynEdit);
var
  frmMemo: TFrmMemo;
begin
  Screen.Cursor := crHourGlass;
  frmMemo := TfrmMemo.Create(Self);
  try
    frmMemo.Lines := aMemo.Lines;
    if frmMemo.ShowModal = mrOK then
    begin
      aMemo.Lines := frmMemo.Lines;
    end
    else
    begin

    end;
  finally
    frmMemo.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCode.seCodeDblClick(Sender: TObject);
begin
  LaunchBiggerMemo((Sender as TDBSynEdit));
end;

end.
