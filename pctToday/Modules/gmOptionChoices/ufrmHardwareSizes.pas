unit ufrmHardwareSizes;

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
  TfrmHardwareSizes = class(TForm)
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
    tvHardwareSizes: TcxGridDBTableView;
    lvHardwareSizes: TcxGridLevel;
    grdHardwareSizes: TcxGrid;
    dsHardwareSizes: TDataSource;
    tvHardwareSizesID: TcxGridDBColumn;
    tvHardwareSizesDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datHardwareSizes: TFDQuery;
    tvHardwareSizesSmallLarge: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvHardwareSizesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datHardwareSizesBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription, aSmallLarge: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHardwareSizes: TfrmHardwareSizes;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmHardwareSizes.acCancelExecute(Sender: TObject);
begin
  datHardwareSizes.Cancel;
end;

procedure TfrmHardwareSizes.acNewExecute(Sender: TObject);
begin
  if datHardwareSizes.State in [dsEdit, dsInsert] then datHardwareSizes.Post;
  datHardwareSizes.Append;
end;

procedure TfrmHardwareSizes.acPostExecute(Sender: TObject);
begin
  if datHardwareSizes.State in [dsEdit, dsInsert] then datHardwareSizes.Post;
  datHardwareSizes.Close;
  datHardwareSizes.Open;
end;

procedure TfrmHardwareSizes.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datHardwareSizes.Active and (datHardwareSizes.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmHardwareSizes.AlreadyExists(const aDescription, aSmallLarge: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.ParamByName('SmallLarge').AsString := aSmallLarge;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmHardwareSizes.datHardwareSizesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString,
    DataSet.FieldByName('SmallLarge').AsString) then
  begin
    MessageDlg('This Hardware Size already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmHardwareSizes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datHardwareSizes.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datHardwareSizes.Post
    else
      datHardwareSizes.Cancel;
  end;
end;

procedure TfrmHardwareSizes.FormShow(Sender: TObject);
begin
  datHardwareSizes.Close;
  datHardwareSizes.Open;
end;

procedure TfrmHardwareSizes.tvHardwareSizesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
