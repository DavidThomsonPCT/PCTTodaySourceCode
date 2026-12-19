unit ufrmProjectNoConcerns;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, cxClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxCheckBox, cxCalendar,
  FireDAC.Comp.Client, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxGridCustomView, cxGrid,
  FireDAC.Comp.DataSet, System.Actions, Vcl.ActnList, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxContainer, cxDBEdit, cxLabel, Vcl.ActnMan,
  Vcl.ActnCtrls, Vcl.PlatformDefaultStyleActnCtrls, System.UITypes, cxMemo;

type
  TfrmProjectNoConcerns = class(TForm)
    datProjectNoConcerns: TFDQuery;
    dsProjectNoConcerns: TDataSource;
    updProjectNoConcerns: TFDCommand;
    JvCaptionPanel1: TJvCaptionPanel;
    grdProjectNoConcerns: TcxGrid;
    tvProjectNoConcerns: TcxGridDBTableView;
    tvProjectNoConcernsID: TcxGridDBColumn;
    tvProjectNoConcernsProjectID: TcxGridDBColumn;
    tvProjectNoConcernsBuilder: TcxGridDBColumn;
    tvProjectNoConcernsProjectName: TcxGridDBColumn;
    tvProjectNoConcernsDescription: TcxGridDBColumn;
    tvProjectNoConcernsLoggedDate: TcxGridDBColumn;
    tvProjectNoConcernsLoggedBy: TcxGridDBColumn;
    lvProjectNoConcerns: TcxGridLevel;
    Panel1: TPanel;
    cxLabel1: TcxLabel;
    edtBuilder: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtProgramName: TcxDBTextEdit;
    datProjectNoConcernsNoConcernID: TFDAutoIncField;
    datProjectNoConcernsDescription: TStringField;
    datProjectNoConcernsProjectID: TIntegerField;
    datProjectNoConcernsProjectName: TStringField;
    datProjectNoConcernsProgramName: TStringField;
    datProjectNoConcernsBuilder: TWideStringField;
    datProjectNoConcernsLoggedBy: TStringField;
    datProjectNoConcernsLoggedDate: TSQLTimeStampField;
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acCancel: TAction;
    acSave: TAction;
    tvProjectNoConcernsSelected: TcxGridDBColumn;
    tvProjectNoConcernsProgramName: TcxGridDBColumn;
    datProjectNoConcernsSelected: TBooleanField;
    datProductProjects: TFDQuery;
    dsProductProjects: TDataSource;
    mFieldMeasureBookComments: TcxDBMemo;
    cxLabel3: TcxLabel;
    procedure FormShow(Sender: TObject);
    procedure tvProjectNoConcernsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datProjectNoConcernsBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FProjectID: integer;
    FUserID: string;
    procedure GetData;
    procedure SaveData;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmProjectNoConcerns: TfrmProjectNoConcerns;

implementation

{$R *.dfm}

uses udmProjectTimeline;

procedure TfrmProjectNoConcerns.acCancelExecute(Sender: TObject);
begin
  datProjectNoConcerns.Cancel;
  datProjectNoConcerns.CancelUpdates;
  GetData;
end;

procedure TfrmProjectNoConcerns.acSaveExecute(Sender: TObject);
begin
  SaveData;
  GetData;
end;

procedure TfrmProjectNoConcerns.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProjectNoConcerns.Active and ((datProjectNoConcerns.State in dsEditModes) or (datProjectNoConcerns.ChangeCount > 0))) or
     (datProductProjects.Active and (datProductProjects.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProjectNoConcerns.datProjectNoConcernsBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('Selected').AsBoolean then
  begin
    DataSet.FieldByName('LoggedBy').AsString := FUserID;
    DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  end
  else
  begin
    DataSet.FieldByName('LoggedBy').Clear;
    DataSet.FieldByName('LoggedDate').Clear;
  end;
end;

procedure TfrmProjectNoConcerns.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datProjectNoConcerns.State in dsEditModes then datProjectNoConcerns.Post;

  if (datProjectNoConcerns.ChangeCount > 0) or (datProductProjects.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveData
  else
    datProjectNoConcerns.CancelUpdates;
  end;
end;

procedure TfrmProjectNoConcerns.FormShow(Sender: TObject);
begin
  GetData;
end;

procedure TfrmProjectNoConcerns.GetData;
begin
  datProductProjects.Close;
  datProductProjects.ParamByName('ProjectID').AsInteger := FProjectID;
  datProductProjects.Open();

  datProjectNoConcerns.Close;
  datProjectNoConcerns.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectNoConcerns.Open();
  tvProjectNoConcerns.DataController.Groups.FullExpand;
end;

procedure TfrmProjectNoConcerns.SaveData;
begin
  Screen.Cursor := crSQLWait;
  if datProjectNoConcerns.State in dsEditModes then datProjectNoConcerns.Post;
  if datProductProjects.State in dsEditModes then datProductProjects.Post;
  datProjectNoConcerns.DisableControls;
  datProjectNoConcerns.First;
  while not datProjectNoConcerns.eof do
  begin
    updProjectNoConcerns.ParamByName('ProjectID').AsInteger := datProjectNoConcerns.FieldByName('ProjectID').AsInteger;
    updProjectNoConcerns.ParamByName('NoConcernID').AsInteger := datProjectNoConcerns.FieldByName('NoConcernID').AsInteger;
    updProjectNoConcerns.ParamByName('LoggedBy').AsString := datProjectNoConcerns.FieldByName('LoggedBy').AsString;
    updProjectNoConcerns.ParamByName('LoggedDate').AsDateTime := datProjectNoConcerns.FieldByName('LoggedDate').AsDateTime;
    updProjectNoConcerns.ParamByName('Selected').AsBoolean := datProjectNoConcerns.FieldByName('Selected').AsBoolean;
    updProjectNoConcerns.Execute();
    datProjectNoConcerns.Next;
  end;
  datProjectNoConcerns.First;
  datProjectNoConcerns.EnableControls;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectNoConcerns.tvProjectNoConcernsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow:= False;
  if AItem = tvProjectNoConcernsSelected then AAllow := True;
end;

end.
