unit ufrmRoomCategoriesDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, DBClient,
  Provider, ActnList, ADODB, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxTextEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxContainer, cxLabel;

type
  TfrmRoomCategoriesDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsRoomCategories: TDataSource;
    pnlMain: TPanel;
    tvRoomCategories: TcxGridDBTableView;
    lvRoomCategories: TcxGridLevel;
    grdRoomCategories: TcxGrid;
    tvRoomCategoriesID: TcxGridDBColumn;
    tvRoomCategoriesDescription: TcxGridDBColumn;
    datRoomCategories: TFDQuery;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvRoomCategoriesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datRoomCategoriesBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRoomCategoriesDEF: TfrmRoomCategoriesDEF;

implementation

uses udmProjectPlansAmendments;

{$R *.dfm}

procedure TfrmRoomCategoriesDEF.acCancelExecute(Sender: TObject);
begin
  datRoomCategories.Cancel;
end;

procedure TfrmRoomCategoriesDEF.acNewExecute(Sender: TObject);
begin
  if datRoomCategories.State in [dsEdit, dsInsert] then datRoomCategories.Post;
  datRoomCategories.Append;
end;

procedure TfrmRoomCategoriesDEF.acPostExecute(Sender: TObject);
begin
  if datRoomCategories.State in [dsEdit, dsInsert] then datRoomCategories.Post;
  datRoomCategories.Close;
  datRoomCategories.Open;
end;

procedure TfrmRoomCategoriesDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datRoomCategories.Active and (datRoomCategories.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmRoomCategoriesDEF.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('RoomCount').AsInteger > 0;
  end;
end;

procedure TfrmRoomCategoriesDEF.datRoomCategoriesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Room Category already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmRoomCategoriesDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datRoomCategories.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datRoomCategories.Post
    else
      datRoomCategories.Cancel;
  end;
end;

procedure TfrmRoomCategoriesDEF.FormShow(Sender: TObject);
begin
  datRoomCategories.Close;
  datRoomCategories.Open;
end;

procedure TfrmRoomCategoriesDEF.tvRoomCategoriesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
