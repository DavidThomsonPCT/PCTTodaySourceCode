unit ufrmWoodTypes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, DBClient,
  Provider, ActnList, ADODB, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxTextEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.UITypes, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxDropDownEdit;

type
  TfrmWoodTypes = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsWoodTypes: TDataSource;
    pnlMain: TPanel;
    tvWoodTypes: TcxGridDBTableView;
    lvWoodTypes: TcxGridLevel;
    grdWoodTypes: TcxGrid;
    tvWoodTypesID: TcxGridDBColumn;
    tvWoodTypesDescription: TcxGridDBColumn;
    datWoodTypes: TFDQuery;
    qryAlreadyExists: TFDQuery;
    tvWoodTypesApplication: TcxGridDBColumn;
    tvWoodTypesSelectorName: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvWoodTypesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datWoodTypesBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription, aApplication, aSelectorName: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWoodTypes: TfrmWoodTypes;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmWoodTypes.acCancelExecute(Sender: TObject);
begin
  datWoodTypes.Cancel;
end;

procedure TfrmWoodTypes.acNewExecute(Sender: TObject);
begin
  if datWoodTypes.State in [dsEdit, dsInsert] then datWoodTypes.Post;
  datWoodTypes.Append;
end;

procedure TfrmWoodTypes.acPostExecute(Sender: TObject);
begin
  if datWoodTypes.State in [dsEdit, dsInsert] then datWoodTypes.Post;
  datWoodTypes.Close;
  datWoodTypes.Open;
end;

procedure TfrmWoodTypes.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datWoodTypes.Active and (datWoodTypes.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmWoodTypes.AlreadyExists(const aDescription, aApplication
  , aSelectorName: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').Value := aDescription;
  qryAlreadyExists.ParamByName('Application').Value := aApplication;
  qryAlreadyExists.ParamByName('SelectorName').Value := aSelectorName;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmWoodTypes.datWoodTypesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists
    (DataSet.FieldByName('Description').AsString
     ,DataSet.FieldByName('Application').AsString
      ,DataSet.FieldByName('SelectorName').AsString) then
  begin
    MessageDlg('This Wood Type already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmWoodTypes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datWoodTypes.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datWoodTypes.Post
    else
      datWoodTypes.Cancel;
  end;
end;

procedure TfrmWoodTypes.FormShow(Sender: TObject);
begin
  datWoodTypes.Close;
  datWoodTypes.Open;
end;

procedure TfrmWoodTypes.tvWoodTypesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
