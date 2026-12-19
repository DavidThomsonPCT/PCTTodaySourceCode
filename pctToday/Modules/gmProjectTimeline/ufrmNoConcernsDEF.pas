unit ufrmNoConcernsDEF;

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
  cxDropDownEdit, cxCurrencyEdit, cxDBLookupComboBox, Vcl.Grids, Vcl.DBGrids;

type
  TfrmNoConcernsDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    pnlMain: TPanel;
    tvNoConcerns: TcxGridDBTableView;
    lvNoConcerns: TcxGridLevel;
    grdNoConcerns: TcxGrid;
    dsNoConcerns: TDataSource;
    tvNoConcernsID: TcxGridDBColumn;
    tvNoConcernsDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datNoConcerns: TFDQuery;
    qryCategories: TFDQuery;
    dsCategories: TDataSource;
    qryTypes: TFDQuery;
    dsTypes: TDataSource;
    tvNoConcernsConcernTypeID: TcxGridDBColumn;
    tvNoConcernsConcernCategoryID: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvNoConcernsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datNoConcernsBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmNoConcernsDEF: TfrmNoConcernsDEF;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmNoConcernsDEF.acCancelExecute(Sender: TObject);
begin
  datNoConcerns.Cancel;
end;

procedure TfrmNoConcernsDEF.acNewExecute(Sender: TObject);
begin
  if datNoConcerns.State in [dsEdit, dsInsert] then datNoConcerns.Post;
  datNoConcerns.Append;
end;

procedure TfrmNoConcernsDEF.acPostExecute(Sender: TObject);
begin
  if datNoConcerns.State in [dsEdit, dsInsert] then datNoConcerns.Post;
  datNoConcerns.Close;
  datNoConcerns.Open;
end;

procedure TfrmNoConcernsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datNoConcerns.Active and (datNoConcerns.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmNoConcernsDEF.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmNoConcernsDEF.datNoConcernsBeforePost(DataSet: TDataSet);
begin
//  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
//  begin
//    MessageDlg('This Concern already exists.', mtError, [mbOK], 0);
//    Abort;
//  end;
end;

procedure TfrmNoConcernsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datNoConcerns.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datNoConcerns.Post
    else
      datNoConcerns.Cancel;
  end;
end;

procedure TfrmNoConcernsDEF.FormShow(Sender: TObject);
begin
  qryCategories.Close;
  qryCategories.Open();

  qryTypes.Close;
  qryTypes.Open();

  datNoConcerns.Close;
  datNoConcerns.Open;
end;

procedure TfrmNoConcernsDEF.tvNoConcernsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
